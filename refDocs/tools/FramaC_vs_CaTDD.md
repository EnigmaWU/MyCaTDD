# Frama-C vs. CaTDD

## Comparative Analysis and Integration Roadmap

This document compares **Frama-C**, an open-source platform for source-code
analysis of C software, with **CaTDD** (Comment-alive Test-Driven Development).
It follows the comparison-document pattern used for the works in
`refDocs/papers/` and `refDocs/books/`, while accounting for an important
difference: the two subjects are not the same kind of artifact.

Frama-C is a verification **tool and analysis platform**. CaTDD is a
development **method and evidence workflow**. They are complementary rather
than mutually exclusive alternatives.

Evidence snapshot: **2026-11-29**. Frama-C v33 **Arsenic** was the current
stable release listed by the project; Frama-C v34 **Selenium** was listed as a
beta release.

Sources:

- [Frama-C project site](https://frama-c.com/)
- [Frama-C feature and plugin overview](https://frama-c.com/html/kernel-plugin.html)
- [Frama-C documentation](https://frama-c.com/html/documentation.html)
- [Frama-C version index](https://frama-c.com/html/framac-versions.html)
- [ACSL specification language](https://frama-c.com/html/acsl.html)
- [Eva plugin](https://frama-c.com/fc-plugins/eva.html)
- [WP plugin](https://frama-c.com/fc-plugins/wp.html)
- [E-ACSL plugin](https://frama-c.com/fc-plugins/e-acsl.html)
- [Frama-Clang C++ front end](https://frama-c.com/fc-plugins/frama-clang.html)
- [CaTDD method contract](../../methodPrompts/CaTDD_methodPrompt.md)
- [CaTDD category semantics](../../methodPrompts/CaTDD_methodPrompt-categorySemantics.md)
- [CaTDD test-point discovery](../../methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md)
- [CaTDD workflow](../../methodPrompts/CaTDD_methodPrompt-workflow.md)

The Frama-C statements below describe the official product documentation, not
an independent benchmark. The CaTDD statements describe the method in this
repository. Integration proposals are labeled as proposals and must not be
read as already implemented commands or guarantees.

---

## 1. Executive Summary

Frama-C analyzes C source using a shared kernel, the **ANSI/ISO C
Specification Language (ACSL)**, and pluggable analyses. Its central value is
formal evidence about a program:

- **Eva** uses abstract interpretation to compute variable value domains and
  report alarms for supported classes of undefined behavior. It is designed to
  be sound over the modeled program: an operation without an alarm is intended
  to be safe within the supported analysis scope.
- **WP** uses weakest-precondition calculus to prove ACSL contracts for all
  modeled executions. It relies on external solvers or proof assistants and
  commonly needs function contracts, loop invariants, assertions, and other
  annotations.
- **E-ACSL** translates executable ACSL annotations into runtime monitors.
  It checks observed executions, not every possible execution.
- The plugin ecosystem adds executable-state models, temporal properties,
  information-flow analysis, concurrency support, metrics, reporting, code
  navigation, and other specialized capabilities.

CaTDD starts upstream of executable proof. It turns source-backed intent into
User Stories, CaTDD acceptance criteria, Test Points, Test Cases, semantic RED,
GREEN implementation, and traceable evidence. Its main protection is not
"tests exist"; it is the discipline of deciding **why** an obligation exists,
**where** it belongs, and **what observable oracle** distinguishes correct
from incorrect behavior.

The useful relationship is therefore:

```text
Frama-C supplies stronger evidence for precisely modeled C properties.
CaTDD supplies intent, scope, obligation discovery, traceability,
and an executable red/green workflow around that evidence.
```

Frama-C does not replace CaTDD's product reasoning. CaTDD does not make formal
specification unnecessary when a property needs a proof over all executions.

The highest-value integration is a bounded **formal-evidence lane** in
CaTDD: selected C requirements and TPs are linked to ACSL obligations; Eva,
WP, or E-ACSL produce evidence; assumptions, unknowns, timeouts, alarms, and
tool versions are recorded in the same verification ledger as test evidence.

---

## 2. Scope and Terminology

### 2.1 What Frama-C Is

Frama-C is described by its project as:

- Open source.
- Extensible and collaborative.
- Dedicated to source-code analysis of C software.
- Intended for activities ranging from navigating unfamiliar projects to
  certification of critical software.

Its architecture combines a C front end and kernel with analyses implemented
as plugins. ACSL is the behavioral specification language used by several
plugins. Frama-C's strongest claims concern C undefined behavior, memory
safety, formal contracts, and other properties that can be represented in its
models.

C++ input is possible only through the separately distributed Frama-Clang
front end. The official page calls that front end early-stage, incomplete, and
not bug-free. Treating Frama-C as a general C++ verifier would therefore
overstate the documented scope.

### 2.2 What CaTDD Is

CaTDD is a language-agnostic method for evolving structured living comments
into tests and implementation. Its source-of-truth method contract defines:

- Two design stages: Freely Drafting and Classifying Design.
- Verification lenses P0 Functional, P1 Design, P2 Quality, and P3 Addons.
- The P0 categories Typical, Edge, Misuse, and Fault.
- User Story, CaTDD-AC, Test Point, and Test Case traceability.
- Source-first behavior discovery before existing tests are treated as
  coverage evidence.
- Semantic RED, minimum GREEN, anti-test-theater rules, and refactoring.
- Explicit SUT, test-level, and runtime-scope declarations.

CaTDD does not claim exhaustive correctness. It requires that omitted or
unresolved obligations remain visible as questions, gaps, exclusions, or
referrals instead of silently disappearing.

### 2.3 Why This Is Not a Like-for-Like Comparison

| Question | Frama-C | CaTDD |
| --- | --- | --- |
| Primary category | Tool/platform | Engineering method |
| Primary input | C source and ACSL annotations | Product intent, requirements, design sources, and source code |
| Main output | Analysis alarms, inferred domains, proof status, runtime checks, reports, or transformed code | Traceable stories, criteria, test points, tests, implementation, and evidence |
| Primary decision | Is a modeled C property proved, disproved, unknown, or alarmed? | What must be verified, why, at which boundary, and how is it evidenced? |
| Native domain | C and ACSL, with selected front ends and plugins | Language- and tool-independent |

The comparison is useful because each side exposes a weakness in the other:

- Formal analysis can be precise while verifying the wrong or incomplete
  specification.
- Scenario-based TDD can be traceable while proving only a finite sample of
  executions.

---

## 3. Structural Model

```text
┌─────────────────────────────────────────────────────────────────────────┐
│ Frama-C: code-centered formal analysis                                  │
├─────────────────────────────────────────────────────────────────────────┤
│ C source + preprocessor/toolchain configuration                         │
│        ▼                                                                │
│ Frama-C front end and shared abstract syntax tree                       │
│        ▼                                                                │
│ ACSL contracts, assertions, invariants, assumptions, stubs              │
│        ▼                                                                │
│ ┌───────────────┬───────────────────────┬─────────────────────────────┐ │
│ │ Eva           │ WP                    │ E-ACSL                     │ │
│ │ abstract      │ deductive proof       │ runtime annotation checks  │ │
│ │ interpretation│ of all modeled paths  │ on concrete executions     │ │
│ └───────────────┴───────────────────────┴─────────────────────────────┘ │
│        ▼                                                                │
│ alarms / domains / proved / unknown / failed / runtime violation        │
└──────────────────────────────────┬──────────────────────────────────────┘
                                   │ formal evidence for selected properties
                                   ▼
┌─────────────────────────────────────────────────────────────────────────┐
│ CaTDD: intent-to-evidence workflow                                      │
├─────────────────────────────────────────────────────────────────────────┤
│ Source artifacts: stories, requirements, contracts, design, policies    │
│        ▼                                                                │
│ Stage-0 discovery: inventory + rules + examples + questions             │
│        ▼                                                                │
│ Stage-1 design: P0/P1/P2/P3 classification + US/AC/TP/TC ledger         │
│        ▼                                                                │
│ One semantic RED test at a time -> minimum GREEN implementation         │
│        ▼                                                                │
│ Review, traceability, regression, runtime evidence, residual risk       │
└─────────────────────────────────────────────────────────────────────────┘
```

The critical interface is not "CaTDD versus Frama-C." It is the bridge from a
source-backed CaTDD Test Point to a precise formal obligation and back to a
human-readable verification result.

---

## 4. What Frama-C Contributes

### 4.1 ACSL Makes Contracts Machine-Checkable

ACSL is a formal behavioral specification language for C. Its primary concept
is the function contract, including preconditions, postconditions, frame
conditions, loop invariants, variants, assertions, and logical definitions.

This matters to CaTDD because a prose CaTDD-AC can be ambiguous in ways that a
finite test may never expose. An ACSL contract forces explicit choices about:

- What the caller must guarantee.
- What the function guarantees.
- Which memory locations may change.
- What depends on which inputs or state.
- Which loop invariant sustains a proof.
- Which assumptions make the result valid.

Formalization is not neutral: it interprets and can narrow the requirement.
The source-backed CaTDD-AC remains necessary to detect a formally valid but
product-wrong contract.

### 4.2 Eva Provides Automatic Whole-Program Safety Analysis

Eva computes variation domains using abstract interpretation and emits alarms
for supported runtime-error classes. Its documented strengths include:

- Automatic whole-program analysis, with configurable precision.
- Reporting possible invalid memory access, uninitialized reads, integer
  overflow, division by zero, dangling pointers, and other supported undefined
  behaviors.
- Showing inferred value ranges at program points.
- Supporting review through the Frama-C graphical interface and batch alarms.

Its documented technical limits include no support for recursive calls and
sequential-code analysis. Concurrent programs require a suitable concurrency
model or plugin rather than assuming ordinary Eva behavior is unchanged.

The important evidence claim is conditional: Eva's absence of an alarm must be
read relative to the analyzed source, compiler/preprocessor model, supported
language subset, options, assumptions, and any unresolved alarms. "No alarm"
is not automatically "the implementation follows user intent."

### 4.3 WP Provides Deductive Proof

WP proves ACSL contracts using a weakest-precondition approach and discharges
verification conditions through solvers or proof assistants. The official
documentation recommends external proving tools such as Alt-Ergo, Coq, Z3,
CVC4, and other Why3-supported provers.

WP is strongest when the specification and proof guidance are deliberate:

- Function contracts encode the intended behavior.
- Loop invariants carry proof through repetition.
- Intermediate assertions localize difficult reasoning.
- Models, ghost state, and abstractions preserve missing semantic detail.
- Solver and proof-script artifacts can be reproduced.

WP may return proved, failed, unknown, or timeout results. A proof is only as
meaningful as the contract, model, trusted assumptions, toolchain, and
property coverage around it.

### 4.4 E-ACSL Connects Formal Contracts to Runtime Executions

E-ACSL translates executable ACSL annotations into monitoring code. If no
annotation is violated, the instrumented program preserves the original
behavior; when an annotation is violated, it reports the failure.

This is scenario evidence, not universal proof. It is especially useful for:

- Checking a concrete test or workload against ACSL properties.
- Investigating alarms left by Eva.
- Producing counterexamples or diagnostics for annotations WP could not prove.
- Checking supported undefined-behavior classes with RTE annotations.

E-ACSL therefore fits naturally beside CaTDD TCs, but it does not convert a
finite execution into a proof over all executions.

### 4.5 The Plugin Ecosystem Expands the Evidence Surface

The Frama-C plugin catalogue includes capabilities relevant to several CaTDD
lenses:

- **Aoraï** for specifications expressed as Linear Temporal Logic properties.
- **Typestates** for typestate properties.
- **MetAcsl** for high-level ACSL requirements.
- **Mthread** for concurrent C analysis and shared-variable/mutex information.
- **SecureFlow** for information-flow analysis, with the official catalogue
  marking it proprietary and no longer under active development.
- **RTE** for runtime-error annotations.
- **Report** and **MdR** for annotation status reporting, including Markdown
  and SARIF reports for MdR.
- **Metrics**, **Scope**, **Occurrence**, **Dive**, **Impact**, and **Slicing**
  for navigation, metrics, and change comprehension.

Plugin availability, maturity, license, and maintenance status differ. A
verification plan must name the exact plugin and version rather than saying
"Frama-C proves it."

---

## 5. What CaTDD Contributes

### 5.1 A Source-First Chain from Intent to Evidence

CaTDD's TestEvidenceChain answers two distinct questions:

```text
WHY:
source artifact -> rule/invariant -> Test Point -> observable oracle -> category

HOW:
category -> US/AC/TP/TC -> Test Case -> RED/GREEN test
```

Frama-C proves an obligation after that obligation has been expressed. CaTDD
requires evidence that the right obligation was selected, that its SUT boundary
is known, and that its source and expected observation are recorded.

### 5.2 Systematic Discovery Across Verification Lenses

CaTDD does not treat a happy-path example as coverage. It sweeps:

- P0 Functional: Typical, Edge, Misuse, and Fault.
- P1 Design: State, Capability, Interaction, and Concurrency.
- P2 Quality: Performance, Robust, Compatibility, Configuration, Diagnosis,
  and Security.
- P3 Addons: Demo/Example.

This is broader than Frama-C's native formal semantics. Some categories map
well to ACSL proofs; others require E-ACSL, another analyzer, system tests,
measurement, architecture review, or an explicitly recorded gap.

### 5.3 A Strict Caller/Environment Boundary

CaTDD's SUT declaration distinguishes:

- P0 Misuse: the caller violates the public contract.
- P0 Fault: the caller is valid, but an external dependency or runtime fails.

This distinction is essential for Frama-C integration. A precondition such as
`requires \valid(a + (0..n-1))` says what the callee assumes. It does not by
itself prove that every caller enforces the precondition or that the product
returns a graceful rejection when the precondition is violated.

Likewise, a formal C function model does not automatically cover filesystem,
network, hardware, or deployment failures outside that model.

### 5.4 Explicit Evidence Status Instead of Binary Theater

CaTDD distinguishes meaningful RED from broken tests and records unresolved
questions, gaps, exclusions, and referrals. A formal-evidence lane needs the
same honesty:

- `PROVED` is not `ALL_REQUIREMENTS_VERIFIED`.
- `NO ALARM` is not `NO FUNCTIONAL BUG`.
- `UNKNOWN` or `TIMEOUT` is not a pass.
- A failed proof can reveal a weak specification just as often as a code bug.
- A runtime monitor passing one workload is not a universal proof.

---

## 6. SAME Analysis: Where They Align

### 6.1 Explicit Specifications Before Confidence

Both reject the idea that compiling and running a few examples is sufficient.
Frama-C requires explicit ACSL contracts for functional proof. CaTDD requires
source-backed ACs and TPs before implementation.

### 6.2 Observable Oracles

An ACSL `ensures` clause and a CaTDD `THEN` obligation both need an observable
result that distinguishes correct from incorrect behavior. Both become weak
when the oracle only restates implementation internals or assumes the intended
postcondition without justification.

### 6.3 Coverage Beyond the Happy Path

Eva reasons over abstract sets of possible values and WP reasons over modeled
control-flow paths. CaTDD discovers valid boundaries, misuse, dependency
failure, state transitions, concurrency, and quality-envelope scenarios.

They attack different failure spaces:

- Frama-C asks whether all modeled C executions satisfy expressed properties.
- CaTDD asks whether the expressed and tested properties account for the
  product and operational obligations.

### 6.4 Evidence Must Be Reproducible

WP proof results depend on source, ACSL, models, prover versions, and proof
scripts. Eva results depend on source preprocessing, assumptions, options, and
plugin version. CaTDD evidence depends on source references, stable IDs,
fixtures, environment, and test status.

Both benefit from a versioned evidence record rather than a screenshot or an
unsupported claim.

### 6.5 Anti-Vacuity Is a Shared Concern

Frama-C can prove a vacuous or overly narrow contract if its preconditions or
model assumptions exclude the interesting cases. CaTDD's anti-test-theater rule
similarly rejects tests whose assertions cannot detect a broken SUT.

Formalization does not eliminate the question:

> Does this evidence distinguish the intended obligation from a plausible
> wrong implementation?

---

## 7. DIFF Analysis: Important Divergences

| Dimension | Frama-C | CaTDD |
| --- | --- | --- |
| Artifact type | Verification platform | Development and verification-design method |
| Primary language | C, with ACSL; C++ through a limited separate front end | Language-agnostic |
| Starting point | Existing C source plus a formal model/specification | Source-backed user and design intent before code |
| Primary assurance | Proved contract, absence of supported alarms, or monitored execution | Traceable, source-backed, executable evidence for a declared scope |
| Quantification | Eva over abstract states; WP over modeled paths | Finite test scenarios plus declared discovery scope; formal tools may strengthen selected TPs |
| Main specification medium | ACSL contracts and plugin-specific annotations/properties | US/AC/TP/TC artifacts, design documents, and code-adjacent living comments |
| Failure model | Program semantics, undefined behavior, contract violations, or modeled properties | Product contract, model, misuse/fault, quality envelope, and operational evidence |
| External dependencies | Must be modeled, stubbed, or kept outside the proof boundary | P0 Fault and system/real-runtime testing remain explicit obligations |
| Tooling dependence | Strong: front end, plugin set, solvers, annotations, versions, configuration | Tool-neutral by design; evidence adapter records concrete tool results |
| Human interaction | Often substantial for contracts, invariants, proof guidance, alarms, and stubs | Manual or agent-assisted discovery, design review, RED/GREEN loop, and lifecycle gates |
| Scope limitation | Supported C subset, plugin capability, models, and proof assumptions | Declared SUT, class sweep, test level, runtime scope, exclusions, and residual risk |
| Best at answering | "Does this C implementation satisfy this formal property under these assumptions?" | "Why should this obligation hold, what must prove it, and what evidence closes the declared scope?" |

A common mistake is to interpret CaTDD's "green" and Frama-C's "proved" as the
same status. They are not:

- Green means the executed TC passed in its declared environment.
- Proved means the modeled verification condition was discharged for all
  executions covered by the formal assumptions.

Neither status alone proves that all source obligations were discovered.

---

## 8. Mapping Frama-C Evidence to CaTDD Categories

This section proposes integration boundaries. It does not reclassify an
obligation solely because Frama-C can analyze it.

| CaTDD lens/category | Possible Frama-C role | Limit that must remain visible |
| --- | --- | --- |
| P0 Typical | WP contract proof for ordinary valid calls | The contract must reflect the source-backed product obligation, not only current code behavior. |
| P0 Edge | WP assertions/invariants for boundaries; Eva value domains; E-ACSL checks on boundary TCs | A proof over all modeled values does not choose the product boundary; CaTDD discovery still owns boundary selection. |
| P0 Misuse | Prove behavior when guards are present; model caller-contract violations explicitly; test rejection paths | A callee precondition proves the callee under valid caller assumptions, not the caller's rejection behavior or every call site's compliance. |
| P0 Fault | Prove resilience only for explicitly modeled dependency failures | Filesystem, network, hardware, process, and deployment faults remain outside a pure C semantic model unless represented. |
| P1 State | WP/Aoraï/typestate plugins for invariants, transitions, and temporal properties | The state model must come from confirmed design sources; a verifier cannot infer product lifecycle policy. |
| P1 Capability | Prove limits or invariants in a formal model | Numeric limits and responsibility ownership still require source-backed design. |
| P1 Interaction | Prove modeled call sequences and handoff contracts | External protocol behavior may require a separate model; proof does not observe a real peer. |
| P1 Concurrency | Use the relevant concurrency model/plugin, such as Mthread, or a specialized analysis | Eva's ordinary documented scope is sequential; concurrency assumptions must be explicit and validated for the selected plugin. |
| P2 Performance | Not a primary Frama-C proof target; metrics may support review | Timing, throughput, power, and resource budgets require measurement on the named workload and target. |
| P2 Robust | Prove selected safety invariants; E-ACSL on stress workloads | Formal safety does not establish recovery policy or long-duration operational behavior by itself. |
| P2 Compatibility | Not a general compatibility oracle | Toolchain, ABI, library, platform, and protocol matrices remain separate evidence. |
| P2 Configuration | Prove conditional logic under modeled configuration values | Build/deployment precedence and invalid-configuration expectations come from design sources. |
| P2 Diagnosis | Reporting plugins can expose analysis status and trace evidence | Tool diagnostics do not prove the product's required operator-facing diagnostic contract. |
| P2 Security | Prove explicit access/information-flow/safety properties using suitable plugins and policies | Security proof is scope-limited to the threat and property model; unavailable or archived plugins cannot be assumed. |
| P3 Demo/Example | Instrument documented examples with E-ACSL | An example remains an example and cannot replace P0/P1/P2 evidence. |

### 8.1 Suggested Semantic Placement

- Put the intended C interface contract in `iWhyD`, where design and interface
  decisions belong.
- Keep the product-facing obligation in `youWantR` and the CaTDD-AC. ACSL
  must not become the only statement of what the user needs.
- Define the authoritative TP in the verification-design ledger.
- Implement the TP through a TC and/or a named formal check.
- Record the formal check's assumptions and result as evidence for that TP.

Do not create a parallel "Frama-C TP" taxonomy. A formal property is one
possible verification mechanism for an existing source-backed TP.

---

## 9. Proposed CaTDD Formal-Evidence Lane

The following is a recommended integration design, not current CaTDD behavior.

### 9.1 Minimal Ledger Extension

For a TP whose evidence uses Frama-C, add these columns or linked records:

| Field | Purpose |
| --- | --- |
| `FormalModelRef` | ACSL source, model file, or specification artifact |
| `Analysis` | `eva`, `wp`, `e-acsl`, `aorai`, `mthread`, or exact plugin |
| `ToolVersion` | Frama-C and plugin version |
| `Configuration` | Command, options, preprocessor defines, stubs, and prover versions |
| `Assumptions` | Caller preconditions, modeled environment, trusted code, and unsupported constructs |
| `Result` | `PROVED`, `NO_ALARM`, `ALARM`, `FAILED`, `UNKNOWN`, `TIMEOUT`, `NOT_RUN`, or `RUNTIME_VIOLATION` |
| `Artifact` | Machine-readable report, log, SARIF, or proof archive |
| `ScopeRelation` | Which part of the TC/TP the formal result actually covers |
| `ResidualRisk` | What remains unproved, unmodeled, sampled, or dependent on another lane |

The important field is `ScopeRelation`. Without it, a narrow proof can be
mistaken for broad requirement coverage.

### 9.2 Suggested Joint Workflow

1. Declare the SUT, C language subset, compiler/preprocessor environment, test
   level, and runtime scope.
2. Discover and classify TPs using the normal CaTDD method.
3. Select only TPs with a legitimate formal property and a source-backed
   oracle.
4. Write or refine the ACSL contract in the design artifact, retaining links
   to the AC/TP and call-site assumptions.
5. Confirm that at least one semantic RED test or intentionally failing formal
   check demonstrates the obligation before claiming implementation support.
6. Run the selected Frama-C analyses with a pinned configuration.
7. Resolve, justify, or retain every alarm, failed goal, unknown, and timeout.
8. Run E-ACSL on relevant concrete TCs when runtime evidence adds value.
9. Record evidence and residual risk per TP.
10. Run the normal CaTDD review and regression gates.

A proof added after an implementation already exists is still useful, but it
is vulnerable to specification-by-code. The source-first review must happen
before the contract is accepted.

### 9.3 Evidence Composition

One TP may require more than one evidence mechanism:

| Claim | Possible evidence |
| --- | --- |
| Function returns a mathematically correct result for all valid states | WP proof of ACSL postcondition |
| No supported undefined behavior in the modeled program | Eva with zero unresolved alarms and documented assumptions |
| The actual workload never violates an instrumented contract | E-ACSL runtime check |
| Invalid caller inputs are rejected with a product-defined error | Concrete test or E-ACSL over a modeled rejection path; a WP precondition alone is insufficient |
| Missing file leaves persisted state unchanged | Fault-injection system test plus, when modeled, a formal invariant |
| Throughput remains above target on the production board | Measurement on the named target and workload |

The status of the TP is only as strong as the coverage of all claims needed by
its AC.

### 9.4 Evidence State Machine

```text
NOT_RUN
  -> CONFIGURED
  -> RUN
       -> PROVED / NO_ALARM / PASSED_RUNTIME_CHECK
       -> FAILED / ALARM / RUNTIME_VIOLATION
       -> UNKNOWN / TIMEOUT / UNSUPPORTED

Only the first success branch can count as positive evidence,
and only for the modeled scope and listed assumptions.
```

Unsupported or unmodeled is not a pass. It is a residual-risk outcome that
must remain visible to CaTDD review.

---

## 10. Recommended First Proof of Concept

Choose one small, pure C unit with no unsupported recursion. Use a
source-backed contract with an ordinary path and a boundary condition.

Suggested POC:

1. Select one P0 Typical TP and one P0 Edge or Misuse TP from a real story.
2. Write a CaTDD-AC with an explicit `From`, `Given`, `When`, `Then`, and
   `Counter`.
3. Express the intended function contract in ACSL and link it to both TPs.
4. Add one focused RED test that fails on the intended domain assertion.
5. Implement minimum GREEN code.
6. Run Eva for supported undefined-behavior analysis and retain all alarms or
   explain their absence.
7. Run WP for the contract; preserve proved, failed, unknown, timeout, and
   solver evidence.
8. Run E-ACSL on the focused test or executable workload.
9. Record the three results separately in the TP ledger.
10. Deliberately inject a plausible domain defect and confirm that at least
    one evidence lane detects it.

The last step is a formal analogue of CaTDD's semantic falsification and
anti-test-theater checks. It guards against a contract that is proved but too
weak to detect the defect the story cares about.

### 10.1 POC Acceptance Criteria

- Stable links exist from source -> AC -> TP -> TC/formal obligation.
- The ACSL contract is reviewable by both product/design and verification
  reviewers.
- Frama-C version, options, preprocessors, models, stubs, and solvers are
  recorded.
- No alarm, failed goal, unknown, or timeout is silently treated as success.
- Eva, WP, and E-ACSL claims are not conflated.
- A seeded defect is detected by the intended oracle.
- Residual risk is explicit.

---

## 11. Failure Modes and Guardrails

### 11.1 "Frama-C proved the program correct"

Too broad. Record:

- Which functions and properties?
- Which plugin and version?
- Which assumptions and stubs?
- Which goals were proved, failed, unknown, or not generated?
- Which product obligations were never formalized?

### 11.2 "There are no Eva alarms, so there are no bugs"

Too broad. Eva can prove the absence of supported runtime-error alarms in its
model; it does not prove functional intent, external-system behavior, timing,
or obligations absent from the model.

### 11.3 "The precondition is proved, so misuse is handled"

WP can prove a function under its precondition. CaTDD P0 Misuse asks whether
the SUT detects or rejects callers that violate the public contract. That
often requires a separate guarded path, test, or model.

### 11.4 "E-ACSL ran successfully, so the property is proved"

E-ACSL checks the executions that actually occur. Universal proof requires a
suitable static analysis and assumptions.

### 11.5 "ACSL was generated from the implementation"

This can ratify the implementation's current behavior and erase the original
intent. Source-first contract derivation and independent review are mandatory.

### 11.6 "Frama-C supports all C++"

The official C++ front end is separately distributed, incomplete, and
explicitly without bug-freeness guarantees. Language support must be verified
for the exact project and plugin combination.

### 11.7 "The proof is green in CI"

A green proof job without archived goals, assumptions, versions, and artifacts
is not reproducible evidence. A job can also be green because no goals were
generated.

### 11.8 "The formal proof replaces the test"

Use the evidence mix required by the TP. Keep at least one executable domain
test where feasible, especially to validate that the formal model is connected
to the intended product behavior. This is a repository recommendation, not a
claim that every CaTDD TP must have both mechanisms.

---

## 12. Decision Guidance

Use Frama-C when the obligation is:

- C-specific.
- Precisely expressible in ACSL or a supported plugin language.
- Concerned with supported undefined behavior, memory safety, functional
  contracts, temporal/state properties, information flow, or another modeled
  formal property.
- Important enough to justify contracts, invariants, stubs, and proof
  maintenance.
- Reproducible with a pinned toolchain.

Stay with conventional scenario testing when the obligation is:

- Primarily a product workflow or user-visible contract across non-C
  components.
- Dependent on real filesystem, network, hardware, UI, performance, or
  deployment behavior.
- Too ambiguous to formalize until a source decision is made.
- Better evidenced by a targeted integration or system test.

Use both when formalized correctness is necessary but the real environment or
product workflow remains relevant.

The decision is not "which method wins." It is:

> Which evidence is sufficient for this source-backed Test Point,
> and what residual risk remains?

---

## 13. Conclusion

Frama-C's most valuable contribution to CaTDD is not another category or test
workflow. It is a way to replace selected finite examples with much stronger
formal evidence for precise C properties.

CaTDD's most valuable contribution to a Frama-C-heavy workflow is protection
against proving the wrong contract. It supplies source provenance, obligation
discovery, SUT boundaries, misuse/fault separation, traceability, and an
explicit place for unresolved assumptions and gaps.

The defensible integration principle is:

> Frama-C proves selected formal properties.
> CaTDD governs why those properties matter, which obligations they cover,
> how their evidence is linked, and what remains unknown.

---

## 14. External References

- Frama-C. [Project overview](https://frama-c.com/).
- Frama-C. [Kernel and plugin catalogue](https://frama-c.com/html/kernel-plugin.html).
- Frama-C. [Documentation index](https://frama-c.com/html/documentation.html).
- Frama-C. [Version index](https://frama-c.com/html/framac-versions.html).
- Frama-C. [Eva plugin](https://frama-c.com/fc-plugins/eva.html).
- Frama-C. [WP plugin](https://frama-c.com/fc-plugins/wp.html).
- Frama-C. [E-ACSL plugin](https://frama-c.com/fc-plugins/e-acsl.html).
- Frama-C. [ACSL specification language](https://frama-c.com/html/acsl.html).
- Frama-C. [Frama-Clang C++ front end](https://frama-c.com/fc-plugins/frama-clang.html).

Repository references:

- [`methodPrompts/CaTDD_methodPrompt.md`](../../methodPrompts/CaTDD_methodPrompt.md)
- [`methodPrompts/CaTDD_methodPrompt-categorySemantics.md`](../../methodPrompts/CaTDD_methodPrompt-categorySemantics.md)
- [`methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md`](../../methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md)
- [`methodPrompts/CaTDD_methodPrompt-workflow.md`](../../methodPrompts/CaTDD_methodPrompt-workflow.md)

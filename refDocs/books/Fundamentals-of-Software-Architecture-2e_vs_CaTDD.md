# Fundamentals of Software Architecture (2e) vs. CaTDD

## Comparative Analysis and Architecture-Evolution Roadmap

This artifact compares Mark Richards and Neal Ford's *Fundamentals of Software Architecture, Second Edition* with the current CaTDD method and Px-SpecFlow command system. It follows the comparative-analysis pattern used for the SGRM and EPIC papers, but adapts that pattern to a practitioner book rather than an empirical research publication.

Evidence sources:

- [source book][source-book]
- [CaTDD method prompts](../../methodPrompts/)
- [CaTDD slash commands](../../slashCommands/)
- The current architecture and verification-design templates under [`slashCommands/templates/`](../../slashCommands/templates/)

[source-book]: <../epubs/Fundamentals of Software Architecture{Mark Richards, Neal Ford}.epub>

The book is a synthesis of architecture practice. Its case studies and rules of thumb are not controlled experiments. This analysis treats its claims as context-sensitive design heuristics, not conclusive empirical evidence.

---

## 1. Executive Summary

CaTDD is already a source-first, evidence-producing engineering method. It has a mature chain from user intent through design, test-point discovery, executable US/AC/TC contracts, semantic RED/GREEN evidence, bounded review gates, and closure. Its current architecture lane also includes architectural drivers, quality scenarios, C4-style views, cross-view consistency checks, module and consuming system boundaries, verification topology, and EPIC specification-quality evidence.

The book therefore should not be used to replace that system. Its value is to strengthen the reasoning that must occur **before** a boundary becomes a detailed design or test obligation:

1. Which business drivers become architecturally significant characteristics?
2. Which characteristic profile belongs to which independently scoped part of the system?
3. Which structure and technology choices represent the least-worst trade-off for that context?
4. Which decisions must remain durable, supersedable, and governed after delivery?

The largest remaining gap is not missing C4 diagrams. It is the absence of an explicit architecture-reasoning ledger that connects:

```text
business concern
  -> explicit/implicit characteristic
  -> composite decomposition
  -> measurable quality scenario
  -> architecture quantum
  -> component/style/pattern alternatives
  -> decision and consequences
  -> detail constraints
  -> TP/TC evidence
  -> fitness function and risk trend
```

The recommended evolution has three priorities:

1. **Derive and scope architectural characteristics before decomposing components.**
2. **Turn Key Decisions into a durable, contextual ADR-grade decision ledger.**
3. **Carry architecture decisions into executable fitness functions and risk evidence, not only prose review.**

CaTDD is stronger than the book's generic guidance in behavioral test design, defensive test-point discovery, executable evidence, runtime environment ownership, bounded agent execution, and artifact traceability. The book is stronger in architectural framing, characteristic selection, quantum thinking, style/pattern trade-offs, decision durability, risk storming, and organizational intersections.

---

## 2. What the Book Contributes

### 2.1 Architecture Is Contextual

The book defines architecture through the interaction of:

- Architecture style.
- Architecture characteristics.
- Logical components.
- Architecture decisions.

It repeatedly rejects universal answers. A trade-off is valid only in a business, technical, organizational, and temporal context. This aligns naturally with CaTDD's refusal to invent requirements and its `ONE-MORE-THING` safety rule.

### 2.2 Architecture and Design Form a Spectrum

Architecture versus design is determined by:

- Strategic versus tactical impact.
- Effort required to change the decision.
- Significance of the trade-offs.

This is useful for CaTDD routing. `SPEC_makePlan` currently distinguishes intent, requirement, design, and implementation orientation. The book supplies a more precise architectural-significance test for deciding whether a choice belongs in `README_ArchDesign.md`, detail design, or ordinary implementation.

### 2.3 Characteristics Must Be Selected, Not Accumulated

An architectural characteristic should be:

- Independent of domain behavior.
- Important to system success.
- Significant enough to influence structure.

The book warns against maximizing every desirable "-ility." Supporting too many characteristics creates complexity and generic architecture. Systems generally need a small set of critical characteristics and the "least worst" combination.

### 2.4 Architecture Characteristics Have Scope

The architecture quantum is the book's most important contribution to modern decomposition. A quantum is the smallest independently deployable, functionally cohesive part of the system, with low external implementation coupling and its own quality-characteristic scope.

This changes the question from:

> What are the system's quality requirements?

to:

> Which characteristics apply to which independent scope, and which shared dependencies collapse multiple scopes into one quantum?

### 2.5 Components Emerge and Are Refined Iteratively

The book treats initial components as "empty buckets." They are populated by user stories, challenged through role/responsibility analysis, and refined when architectural characteristics demand different boundaries.

CaTDD already performs a version of this with story-to-component traceability. The missing piece is to make characteristic scope and coupling part of the decomposition feedback loop.

### 2.6 Styles and Patterns Are Different Things

An architecture style describes topology, physical architecture, deployment, communication, and data topology. A pattern is a contextualized solution to a recurring problem. Patterns can be implemented in many ways, and "best practice" language often conceals missing trade-off analysis.

CaTDD's architecture template does not require an explicit style or pattern decision. Its Key Decisions table can hold such a decision, but the current flow does not force style candidates to be evaluated against the characteristics and architectural quanta.

### 2.7 Decisions Need Durable "Why"

The book recommends Architecture Decision Records with context, status, decision, consequences, compliance, and notes. Its decision antipatterns are directly relevant to agentic engineering:

- Covering Your Assets: deferring because the agent or architect fears being wrong.
- Groundhog Day: repeatedly revisiting a decision because rationale was never recorded.
- Email-Driven Architecture: losing a decision because no single system of record exists.

A CodeAgent can reproduce all three at scale unless decisions are stable, retrievable, and reviewable.

### 2.8 Architecture Must Remain Governed

The book connects architecture characteristics to measurements and fitness functions. Examples include:

- Cyclomatic complexity.
- Dependency cycles.
- Distance from the main sequence.
- Layer and dependency rules.
- Chaos, security, and runtime monitors.

This complements CaTDD's later test evidence. Not every architecture characteristic is best proved by a conventional unit test. Architecture needs its own evidence strategy.

### 2.9 Architecture Is an Intersection

The book requires alignment between architecture and:

- Implementation.
- Infrastructure.
- Data topology and structure.
- Engineering practice.
- Team topology.
- System integration.
- Enterprise standards.
- Business environment.
- Generative AI.

CaTDD currently covers several of these through detailed design and verification surfaces, but does not systematically ask about team, data-topology, infrastructure, or enterprise alignment in the architecture gate.

### 2.10 Architecture Is Iterative

The book's laws are:

1. Everything in architecture is a trade-off.
2. Why is more important than how.
3. Most architecture decisions are on a spectrum rather than binary.

It adds that missing trade-offs are usually unidentified trade-offs, and that trade-off analysis cannot be performed once and then frozen permanently.

This supports CaTDD's bounded rework model: architecture is not replaced by a single perfect planning step. It is a sequence of context-sensitive decisions that must be re-evaluated when assumptions, evidence, or the environment changes.

---

## 3. The Current CaTDD Architecture Surface

### 3.1 Method Layer

The method layer owns:

- SUT-centered verification lenses: P0 Functional, P1 Design, P2 Quality, P3 Addons.
- Source-first behavior inventory and test-point discovery.
- The `TestEvidenceChain`.
- AC/TP/TC separation and cardinality.
- Discovery Gate and dispositions.
- Semantic RED, anti-test-theater, and GREEN evidence.
- Runtime scope and test-level distinctions.
- Bounded agent execution and escalation.

Architecture-related method rules already state that:

- P1 State/Capability/Interaction/Concurrency needs a confirmed design source.
- P2 Performance, Robust, Compatibility, Configuration, Diagnosis, and Security need source-backed thresholds, policies, matrices, or exact predicates.
- Domain archetypes never invent product requirements.
- Tests cannot be proposed from architecture vocabulary alone.

### 3.2 Command Layer

`Px-SpecFlow` distinguishes four work orientations:

- Intent-clearing.
- Requirement-oriented.
- Design-oriented.
- Implementation-oriented.

The architecture path is:

```text
SPEC_makePlan
  -> SPEC_takeArchDesign or SPEC_updateArchDesign
  -> SPEC_reviewArchDesign
  -> SPEC_takeDetailDesign or SPEC_updateDetailDesign
  -> SPEC_reviewDetailDesign
  -> SPEC_designTests
  -> P0/P1/P2 test flows
  -> RED/GREEN implementation
  -> IMPL and product-code review
  -> commit and close
```

Architecture work is deliberately manual: autonomous execution is restricted to implementation-oriented work. This matches the book's warning that generative AI can enumerate trade-offs but cannot supply organizational and business wisdom by itself.

### 3.3 Current Architecture Artifacts

`README_ArchDesign.md` currently owns:

- Module context.
- Consuming-system context.
- Architecture goals.
- Stakeholders and concerns.
- ASRs with measurable scenarios.
- Tactics and trade-offs.
- Px-SpecFlow surface coverage.
- C4-style context, container, component, runtime, and deployment views.
- Module boundaries and dependencies.
- Data flow.
- Cross-view consistency checks.
- Embedded/media concerns.
- Key decisions.
- Risks and constraints.

`README_ArchVerifyDesign.md` owns:

- Test levels and what each proves.
- Runtime environments.
- Peer/dependency double credibility.
- System-scope quality scenarios.
- Quadrant balance.
- Promoted TPs.
- Evidence and equipment ownership.

The existing EPIC integration adds specification-sufficiency dispositions to the paired TASKS artifact and checks architecture-relevant EPIC concerns during architecture review.

---

## 4. SAME Analysis: Where the Book and CaTDD Converge

### 4.1 No Guessing

The book treats architecture as contextual and warns that an architect must understand business drivers before selecting a style. CaTDD's `ONE-MORE-THING` and `QUESTION` ledger prevent missing product intent from being converted into tests or code.

Both reject the idea that a model's probable "best practice" is a substitute for decision context.

### 4.2 Trade-Offs Over Silver Bullets

The book says the architect's central job is trade-off analysis. CaTDD's review loop, alternatives, sensitivity/trade-off points, and bounded rework structure already embody the idea that decisions can be rejected and revised.

### 4.3 Quality Must Influence Structure

The book says a characteristic matters architecturally when it changes structure. CaTDD's P1/P2 categories ensure that design and quality requirements become structural or behavioral verification obligations rather than decorative labels.

### 4.4 Iteration

The book treats architecture and components as continuously restructured. CaTDD uses Stage-0 discovery, Stage-1 classification, bounded review loops, and progressive task refinement. Both reject a single perfect up-front design.

### 4.5 Traceability

The book connects user stories to components and decisions to consequences. CaTDD's TestEvidenceChain connects sources through rules, TPs, oracles, categories, US/AC/TC, and execution evidence.

### 4.6 Governance

The book recommends fitness functions and automated architecture checks. CaTDD's review gates and verification designs provide governance locations, but the architecture-to-fitness-function connection is not yet first-class.

### 4.7 Human Responsibility

The book warns that an LLM can generate plausible alternatives but lacks the wisdom to make the right contextual decision. CaTDD enforces human ownership for requirements, design, safety, and ambiguity.

---

## 5. DIFF Analysis: Where They Are Complementary

| Dimension | Book | CaTDD |
| --- | --- | --- |
| Primary purpose | Teach architecture reasoning and practice | Enforce a source-to-evidence software lifecycle |
| Unit of analysis | System, components, quanta, styles, and decisions | Story, AC, design source, TP, TC, test evidence |
| Verification | Discusses metrics and fitness functions | Executes category-specific tests and gates |
| Decision documentation | ADRs and trade-off analysis | Key Decisions plus review feedback and TASKS trajectory |
| Boundary reasoning | Quantum, cohesion, coupling, connascence | Module/consumer boundaries and test-point ownership |
| Style selection | Central topic with comparative styles | Implicit in structure; not a dedicated gate |
| Risk | Risk assessment and risk storming | Security/error/quality reviews; no full architecture risk matrix |
| Evolution | Evolutionary architecture and fitness functions | Bounded story rework; no architecture health trend model |
| AI use | AI supports trade-off ideation; human decides | Agent executes strict gates and escalates ambiguity |
| Evidence type | Practitioner reasoning and case studies | Executable behavior and review evidence |

### 5.1 Breadth vs. Executability

The book supplies breadth across architecture styles, characteristics, decisions, diagrams, risk, team topology, data, infrastructure, and business alignment. CaTDD supplies an executable mechanism for turning selected intent into tests and code.

The integration should not put all book knowledge into every architecture document. It should use the book to ask better questions and CaTDD to control the resulting evidence.

### 5.2 Architecture as Context vs. Architecture as Evidence

The book emphasizes understanding context, trade-offs, and stakeholder needs. CaTDD emphasizes proving behavior under a declared SUT and runtime scope.

Both are necessary:

- Context without evidence produces plausible but unverified architecture.
- Evidence without context can rigorously verify the wrong boundary.

### 5.3 Decision Documentation vs. Decision Execution

CaTDD currently documents selected options and alternatives. The book shows why a decision record must also preserve:

- The forces that made the decision necessary.
- Status and approval authority.
- Consequences and accepted risks.
- Compliance mechanism.
- Supersession history.

The decision should become an executable governance input, not only a table row.

### 5.4 System Quality vs. Test Categories

CaTDD category mapping is powerful, but not every architectural characteristic belongs naturally to one TC category. Examples include:

- Team ownership and Conway alignment.
- Cloud region choice.
- Data residency.
- Enterprise standards.
- Security review-board approval.

These may require manual or organizational evidence rather than an invented unit test. The `Manual` and `Hybrid` evidence concepts already available in CaTDD's discovery method must remain valid for architecture.

---

## 6. Current Strengths and Gaps

### 6.1 Strengths

The current architecture lane is strong in:

- Explicit SUT and consuming-system boundaries.
- Measurable quality scenarios.
- C4-style and runtime/deployment views.
- Cross-view consistency.
- Source-first P1/P2 test design.
- Runtime environments and double credibility.
- Review routing and bounded rework.
- EPIC-aligned artifact-sufficiency tracking.
- Manual-mode control for architecture decisions.

### 6.2 Gap 1: No First-Class Characteristic Derivation

The ASR table records a characteristic, source, scenario, and priority. It does not require the architectural reasoning chain:

```text
business driver -> explicit/implicit -> composite parts -> measurable ASR
-> architectural significance -> affected quantum
```

Without that chain, teams can record plausible ASRs without proving why they are architecturally significant or which part of the system they govern.

### 6.3 Gap 2: No Architecture Quantum Model

The template contains modules, dependencies, and consistency checks, but no first-class quantum table. There is no required answer to:

- What runs and deploys independently?
- Which data/state is coupled to that boundary?
- Which quality profile belongs to each quantum?
- Which synchronous/static dependency collapses quanta together?
- Does the selected style match the number and shape of the quanta?

### 6.4 Gap 3: Key Decisions Are Not Yet ADR-Grade

Current Key Decisions capture:

- Selected option.
- Rationale.
- Alternatives.
- Implications.
- Status.

They do not consistently capture:

- Decision ID and context/forcing conditions.
- Weighted selection criteria.
- Sensitivity and trade-off points in the selected context.
- Compliance/evidence mechanism.
- Owner/approval authority.
- Supersedes/superseded-by links.
- Re-evaluation triggers.

### 6.5 Gap 4: Fitness Functions Are Not First-Class

Architecture review can check that risks and trade-offs are visible, but it does not require every critical architecture characteristic or constraint to name:

- A fitness mechanism.
- A measured signal or exact predicate.
- A threshold.
- A check location.
- An evidence owner.
- A status or risk trend.

This leaves a gap between architecture intent and continuous governance.

### 6.6 Gap 5: Risk Analysis Is Not Architecture-Level

CaTDD has error, security, performance, and robustness reviews. The architecture template's risk section is a small bullet list. It does not provide:

- Impact x likelihood scores.
- Context or criterion aggregation.
- Unknown-technology risk treatment.
- Risk direction/trend.
- Mitigation ownership.
- Stakeholder participation or risk-storming evidence.

### 6.7 Gap 6: Architecture Intersections Are Incomplete

The current template covers implementation, infrastructure, runtime, data flow, embedded/media, and security/verification boundaries well. It does not explicitly check:

- Data topology and data structure alignment.
- Read/write priority.
- Engineering-practice alignment.
- Team topology/Conway alignment.
- Enterprise standards.
- Business-environment alignment.
- Technology/portfolio evolution.

### 6.8 Gap 7: Style and Pattern Selection Are Implicit

The architecture document can contain a component topology without naming or justifying the architectural style and patterns that shape it. This makes it harder to inspect whether the selected default characteristics fit the ASRs.

The fix is not a giant style catalogue in every document. A small decision table is enough:

- Candidate styles/patterns.
- Fit to quanta and ASRs.
- Expected strengths and weaknesses.
- Data/communication implications.
- Team/operations implications.
- Selected hybrid and consequences.

---

## 7. What CaTDD May Learn from the Book

### Refinement 1: Add an Architecture Characteristic Derivation Ledger

**Book insight:** Architecture characteristics are business-driven, sometimes implicit, often composite, and valuable only when they affect structure.

**CaTDD action:** Add a compact table before the ASR table:

| Driver / concern | Explicit or implicit | Composite decomposition | ASR ID | Why architectural | Quantum |
| --- | --- | --- | --- | --- | --- |
| Time to market | Explicit | Agility, deployability, testability | ASR-01 | Changes structure | Q-01 |

The table should support:

- Explicit requirements.
- Implicit domain concerns.
- Composite characteristics such as agility.
- A decision that a concern is important but not architectural at this boundary.
- Stakeholder/source evidence.

### Refinement 2: Add an Architecture Quanta Table

**Book insight:** A quantum is the smallest independently deployable, functionally cohesive scope whose characteristics can be analyzed together.

**CaTDD action:** Add:

| Q-ID | Responsibility | Deployment unit | Owned data/state | Static dependencies | Characteristic profile |
| --- | --- | --- | --- | --- | --- |
| Q-01 | Command execution | CLI process | Session state | Model provider adapter | Reliability high; latency bounded |

Then require every ASR and major component to identify its quantum or explain why it is cross-quantum. This exposes accidental distributed monoliths and premature service splits.

### Refinement 3: Upgrade Key Decisions to an ADR-Grade Ledger

**Book insight:** A durable decision explains why, records alternatives and consequences, and identifies how compliance will be checked.

**CaTDD action:** Extend the Key Decisions table or link each row to an ADR with:

- Decision ID.
- Status and owner/approver.
- Context and forces.
- Alternatives and weighted criteria.
- Selected decision.
- Sensitivity/trade-off points.
- Consequences and accepted risks.
- Compliance/evidence mechanism.
- Supersedes/superseded-by.
- Re-evaluate when condition.

This strengthens the book's "why over how" rule and prevents Groundhog Day re-litigation in agent sessions.

### Refinement 4: Require Fitness-Function Candidates in Architecture Review

**Book insight:** Architectural characteristics need objective integrity assessments and continuous governance.

**CaTDD action:** Add an architecture fitness table:

| Characteristic / decision | Fitness type | Signal or rule | Threshold | Check point | Owner | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| Module dependency direction | Automated | Forbidden imports/cycles | Zero | CI | Architecture owner | Lint report |
| Recovery | Manual or chaos | Recovery time | Source-backed bound | HIL/staging | Operations | Trace/report |
| Compatibility | Automated/manual | Version matrix result | All supported rows pass | Release | QA | Matrix report |

Promote relevant rows to `README_ArchVerifyDesign.md` as system-scope quality scenarios and evidence obligations. Do not force manual concerns into fake unit tests.

### Refinement 5: Add an Architecture Risk Matrix

**Book insight:** Risk can be assessed by impact x likelihood, with uncertainty increasing risk; risk storming combines individual identification and team consensus.

**CaTDD action:** Add an architecture risk table:

| Risk | Context/criterion | Impact | Likelihood | Uncertainty | Score | Trend | Mitigation | Owner |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Treat unknown or unproven technologies as high risk until evidence exists. Link mitigation to a decision, fitness function, TP, or explicit accepted risk.

### Refinement 6: Add a Style/Pattern Decision Gate

**Book insight:** Style and pattern choices carry different default characteristics, data topologies, communication models, deployment assumptions, and team implications.

**CaTDD action:** Require a small architecture-style decision record when the story selects or changes a system topology:

- Current and candidate styles/patterns.
- Isomorphic topology summary.
- ASR/quantum fit.
- Data topology implications.
- Communication implications.
- Deployment/operations implications.
- Team topology implications.
- Trade-offs and selected hybrid.

This should remain decision-driven. It should not require enumerating every architecture style in every story.

### Refinement 7: Add an Architecture Intersection Checklist

**Book insight:** Architecture must align with implementation, infrastructure, data, teams, integration, enterprise standards, and the business environment.

**CaTDD action:** Add a short consistency checklist or table:

| Intersection | Question | Evidence / owner |
| --- | --- | --- |
| Data | Does topology and data type match the characteristic profile? | Schema/diagram |
| Infrastructure | Can the deployment environment support the claimed qualities? | Environment matrix |
| Team topology | Can ownership and communication support the module boundaries? | Team/ownership note |
| Integration | Are peer qualities, contracts, and quanta compatible? | Contract/failure matrix |
| Enterprise | Are standards and governance constraints satisfied? | Policy link |

Keep it proportional. Not every small story needs the full checklist.

---

## 8. Beyond the Book: Deeper Insights for CaTDD

### 8.1 Architectural Characteristics Are Decision Variables

Architecture characteristics should not become longer non-functional requirement lists. Each selected characteristic changes:

- Which alternatives are credible.
- Which components are separated.
- Which dependencies are allowed.
- Which evidence is required.
- Which operational capabilities must exist.

If a characteristic changes none of these, it may be important product context but not an architectural characteristic for this scope.

### 8.2 Boundary Quality Is a Test-Scope Quality

CaTDD insists on an explicit SUT. The book explains why SUT choice cannot be arbitrary: it determines static coupling, operational coupling, data ownership, and the evidence boundary.

Therefore, architecture design should choose test boundaries via quanta and component ownership, not after test files have already been created.

### 8.3 Architecture Decisions Are Agent Contracts

An ADR is not only historical documentation. For a CodeAgent it is an executable constraint set:

- Allowed dependency directions.
- Required interface/adapter shape.
- Data ownership.
- Runtime/deployment rules.
- Prohibited shortcuts.
- Evidence required before a change is accepted.

The book's "Context / Decision / Consequences / Compliance" structure should map directly into CaTDD review checks and discovery questions.

### 8.4 Fitness Functions Extend the TestEvidenceChain Upward

CaTDD's TestEvidenceChain begins with source and rule. The book adds a prior evidence layer:

```text
Business driver
  -> Architecture characteristic
  -> ASR
  -> Architecture decision
  -> Fitness function / system quality scenario
  -> TP
  -> TC
  -> RED/GREEN/runtime evidence
```

This creates an architecture-to-test chain rather than two disconnected document systems.

### 8.5 Structural Coupling Has Locality

The book's connascence guidance says strong coupling is more acceptable within a close boundary and should weaken as distance increases. This supports:

- Strong contract detail inside a module.
- Loose contracts across quanta.
- Explicit integration tests only at high-distance boundaries.
- Avoidance of stamp coupling through broad event or DTO payloads.

CaTDD's P1 Interaction and P0 Fault categories can encode these boundaries, but the architecture design must first explain where distance and ownership change.

### 8.6 Not Every Architectural Concern Produces a Conventional Test

Agility, team alignment, cloud-region policy, enterprise standards, and organizational risk may not be unit-testable. CaTDD should preserve manual, hybrid, monitoring, chaos, inspection, and decision evidence rather than forcing all concerns into executable tests or classifying them as untestable.

This is consistent with the book's fitness-function definition: any mechanism that provides an objective integrity assessment.

### 8.7 Architecture Debt Is Evidence Debt

An implementation can satisfy its current tests while silently eroding an architecture decision. Examples:

- A controller imports the database package directly.
- Two services share a hidden database.
- A new adapter bypasses a security port.
- A synchronous call crosses two independently scaled quanta.

These are not necessarily missing behavior tests. They are missing architecture fitness evidence. CaTDD should treat them as architecture debt with a route to a gate, ADR compliance rule, or risk acceptance.

### 8.8 CaTDD Can Make "Least Worst" Operational

The book says to seek the least-worst architecture rather than the best one. CaTDD can operationalize this by requiring:

- Context and business priorities.
- Alternative candidates.
- Explicit weights or rationale.
- Consequences and accepted risks.
- Re-evaluation triggers.

This avoids an agent selecting a pattern because it is common in its training data.

### 8.9 Architecture Should Control Agent Autonomy

The book warns that AI can enumerate options but not make context-sensitive judgment. CaTDD already restricts architecture work to `manualMode`.

The next refinement is to have the approved architecture produce a machine-readable constraint surface, so autonomous implementation work is bounded by decisions rather than only by tests.

### 8.10 Reviews Need Both Viewpoint and Evidence Independence

Architecture reviews should preserve two independent lenses:

- Stakeholder/viewpoint completeness.
- Evidence and constraint compliance.

A diagram can satisfy the first while saying nothing about whether the system's selected characteristics are measurable or protected. A fitness function can satisfy the second while missing a stakeholder concern. Neither lens replaces the other.

---

## 9. Proposed Integrated Architecture Model

### 9.1 End-to-End Chain

```text
Business / domain concern
  -> characteristic derivation
  -> architectural significance test
  -> measurable ASR
  -> quantum scope
  -> component/style/pattern candidates
  -> decision + consequences
  -> detail constraint
  -> discovery TP
  -> category / US / AC / TC
  -> RED/GREEN/runtime evidence
  -> fitness function / risk trend
```

### 9.2 Gate Placement

| Lifecycle point | Architecture question | CaTDD owner |
| --- | --- | --- |
| Story intent | What outcome and scope force architecture? | `SPEC_clearStoryIntent` |
| Requirement review | Which drivers and constraints are authoritative? | `SPEC_reviewUserStory` |
| Architecture design | Which characteristics, quanta, structures, and decisions? | `SPEC_takeArchDesign` |
| Architecture review | Are boundaries, trade-offs, risks, and evidence credible? | `SPEC_reviewArchDesign` |
| Detail design | How are decisions carried into APIs, state, data, and tests? | `SPEC_takeDetailDesign` |
| Verification design | Which quality scenario/TP, environment, and evidence? | Verification designs |
| Implementation review | Did implementation preserve decisions and traceability? | `SPEC_reviewProductCodes` |
| Closure | Are architecture risks and evidence disposition appropriate? | `SPEC_closeUserStory` |

### 9.3 Proposed Compound Gate

```text
architecture_ready =
  every selected characteristic is source-backed, decomposed, and scope-assigned
  AND every critical ASR has a measurable scenario and owning quantum
  AND critical topology decisions have alternatives, consequences, and evidence
  AND high-severity risks have mitigation or accepted-risk records
  AND required views agree on boundaries, dependencies, and deployment placement
  AND critical decisions have a fitness/manual evidence path
  AND no blocking QUESTION or EPIC sufficiency gap remains
```

This should be risk-weighted. A simple reversible module-internal change should not require the full architecture ceremony.

---

## 10. Actionable Evolution Roadmap

### Phase 1: Minimal Template Refinement

Update `README_ArchDesignTemplate.md` with four compact additions:

1. `Architecture Characteristic Derivation`.
2. `Architecture Quanta`.
3. Expanded `Key Decisions` fields or links to ADRs.
4. `Architecture Fitness Functions`.

Keep architecture goals, C4 views, module/consumer context, and the existing EPIC section unchanged.

### Phase 2: Command-Gate Refinement

Update `SPEC_takeArchDesign` to require:

- At least one derivation path from a non-domain driver to a structural decision.
- A quantum assignment for each critical ASR.
- A style/pattern decision when topology changes.
- Fitness evidence or an explicit manual evidence path for critical characteristics.

Update `SPEC_reviewArchDesign` to gate:

- Unscoped qualities.
- Requirements that reach no component/quantum.
- Decisions lacking consequences or compliance.
- Critical constraints lacking evidence ownership.
- Unresolved data/infrastructure/team/enterprise intersections when relevant.

### Phase 3: Architecture Verification Handoff

Extend `README_ArchVerifyDesignTemplate.md` with:

- Fitness-function and risk-trend rows.
- Data/team/infrastructure alignment evidence.
- Manual, monitoring, and chaos evidence classes where tests are inappropriate.
- Explicit links between ASR, decision, quantum, TP, environment, and owner.

### Phase 4: Evaluate Before Expanding

Pilot on several story types:

- Small module-internal change.
- New external integration.
- New independently deployed service/quantum.
- Concurrency or resource-sensitive change.
- Compatibility/migration change.
- Security-sensitive architecture change.

Measure:

- Architecture review rework.
- False blocking on simple stories.
- Missed boundary or quality failures.
- Evidence cost.
- Whether decisions were actually reused in later stories.

---

## 11. Risks and Anti-Patterns

### 11.1 Importing the Entire Book into the Template

This would create a large architecture encyclopedia and encourage shallow checklist completion. Add only fields that change decisions or evidence.

### 11.2 Maximizing Architecture Characteristics

Selecting every desirable "-ility" recreates the complexity the book warns against. Prioritize the smallest set that materially changes structure.

### 11.3 Treating Quantum as a Mandatory Microservice Boundary

A monolithic system can legitimately be one quantum. Quantum analysis can support simplicity as well as distribution.

### 11.4 Turning Every Decision into an ADR

Use architectural significance to decide. Routine tactical choices belong in detail design or code review.

### 11.5 Forcing Every Fitness Function into Unit Tests

Some architecture evidence belongs in static analysis, infrastructure checks, monitoring, chaos experiments, manual review, or governance records.

### 11.6 Letting Diagrams Imply Evidence

A clear diagram explains topology; it does not prove dependency direction, recovery, security, or scale. Each critical claim needs an evidence path.

### 11.7 Using the Book as a Test Oracle

Book examples are illustrative. They do not define the current product's thresholds, business rules, or required behavior.

### 11.8 Treating an Architecture Decision as Permanent

The book's second corollary says trade-off analysis must recur. Decisions need re-evaluation triggers and supersession history.

---

## 12. Synthesis

| Dimension | Book | CaTDD |
| --- | --- | --- |
| Core value | Architecture reasoning and trade-offs | Executable specification and verification |
| Strongest contribution | Quanta, styles, ADRs, risk, evolution | SUT, TestEvidenceChain, RED/GREEN, gates |
| Main limitation | Generic practice; not executable | Reasoning can remain implicit beneath testability |
| Best integration | Architecture decision and evidence model | Source-to-test/runtime evidence engine |

The most defensible conclusion is:

> The book should strengthen CaTDD's architecture reasoning and decision governance; CaTDD should make those decisions executable, traceable, and governable.

The target is not to make every architecture story heavier. It is to ensure that when architecture meaningfully changes the structure, boundaries, dependencies, deployment, data, or quality envelope, the rationale and evidence are preserved well enough for a developer, reviewer, future architect, or CodeAgent to implement the same intent without guessing.

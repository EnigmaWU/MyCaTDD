# {{ProjectName}} Architecture Design

This is the SpecCoding template for project-root `README_ArchDesign.md`. Create or update it from `SPEC_takeArchDesign` or `SPEC_updateArchDesign` when a story changes bounded contexts, module-context architecture, consuming-system context, architecture views, module boundaries, dependencies, data flow, runtime placement, or key decisions.

## When, Where, and Why

| Lens | Use This Template | Do NOT Use / Ownership Boundary |
| --- | --- | --- |
| **When** | Instantiate or update via `SPEC_takeArchDesign` / `SPEC_updateArchDesign` when an active story creates or changes bounded contexts, module/consuming-system context, architecture views, deployment/runtime placement, architecture quanta, ASRs/tactics, or ADR-grade structural trade-offs. | Do NOT use for local detail or bug-fix stories with no architectural boundary change (go directly to `SPEC_takeDetailDesign`). `MUST NOT` create or update `README_ArchDesign.md` when `architecture_scope: verification_only` (which owns `README_ArchVerifyDesign.md` only). |
| **Where** | Place as committed team-shared `SPEC` (`iWhyD`) at project-root `README_ArchDesign.md` or `<module-or-submodule>/README_ArchDesign.md`; when `linked-file` split packaging triggers, place linked view-packet files beside it (`docs/arch/view-<ViewID>-<slug>.md` or sibling `README_ArchView_<ViewID>.md`) while keeping `README_ArchDesign.md` as master index. | Never place under `.catdd/metaspec/` (or `.catdd/spec/` / `.agents/metaspec/`), which stores workflow `metaspec` rather than team-shared `SPEC`. |
| **Why** | Owns architectural `iWhyD` rationale, stakeholder-driven view selection, standardized 8-element view packets, and cross-view element correspondence in `SPEC = youWantR + iWhyD + aiHowC`. | Does not replace `README.md` (project WHAT/WHY + compact file-level SPEC index), `README_UbiLang.md` (canonical term definitions), `README_DetailDesign.md` / `README_StateDesign.md` (exact APIs, schemas, state machines), or `README_ArchVerifyDesign.md` / `README_DetailVerifyDesign.md` (verification topology and authoritative TP ledger). |

## Context

- Story link: {{.catdd/metaspec/doingUS/YYYYMMDD-UserStory.md or todo/done link}}
- Related overview: [README](README.md)
- Related ubiquitous language & concept model: [README_UbiLang](README_UbiLang.md)
- Related detail design: [README_DetailDesign](README_DetailDesign.md)

## Architecture Documentation Roadmap

Use this Tier-2 roadmap to route each reader role directly from their question to the primary view packet(s) and companion SPEC documents. Keep project-root `README.md` (`## SPEC Docs`) as the compact Tier-1 file-level index.

| Reader / Role | Questions Answered | Primary View Packet(s) | Related SPEC Docs |
| --- | --- | --- | --- |
| New Developers / Maintainers | What are the bounded contexts, module ownership boundaries, and key code dependencies? | `V-01` (Context / Module), `V-02` (Component / Static) | `README.md`, `README_UbiLang.md`, `README_DetailDesign.md` |
| Integrators / QA Engineers | How do external consumers interact with this module, where are failure boundaries, and what is verified? | `V-01` (Context), `V-02` (Runtime / Interaction) | `README_UserStories.md`, `README_DetailVerifyDesign.md`, `README_ArchVerifyDesign.md`, `README_ErrorDesign.md` |
| Operators / SREs | How is each quantum deployed, monitored, configured, and recovered at runtime? | `V-03` (Deployment / Allocation), Runtime View | `README_UserGuide.md`, `README_DiagnosisDesign.md`, `README_ResourceDesign.md`, `README_PerfDesign.md` |
| Architects / Reviewers | Which view set was chosen and why, what ASRs/tactics/ADRs govern trade-offs, and how do elements map across views? | `View-Set Selection and Packaging`, `Cross-View Element Correspondence`, `Key Decisions` | `README_UbiLang.md`, `README_SecurityDesign.md`, `README_CompatDesign.md`, `README_ArchVerifyDesign.md` |

## Core System Concepts & Bounded Contexts

<!-- How: System concepts are the KEY to both system architecture and Ubiquitous Language.
  Partition the system into Bounded Contexts and name the canonical concepts each module owns;
  keep exact term definitions and forbidden synonyms in README_UbiLang.md.
  (→ SKILL: define-bounded-contexts + define-ubiquitous-language) -->

| Bounded Context / Module | Subdomain Type (`Core / Supporting / Generic`) | Key Owned Concepts (`README_UbiLang.md`) | Upstream / Downstream Context Map (`ACL / OHS / PL / Conformist`) |
| --- | --- | --- | --- |
| `{{ContextOrModule1}}` | `{{Core}}` | `{{CanonicalConcept1}}`, `{{CanonicalConcept2}}` | {{Upstream/Downstream integration pattern}} |
| `{{ContextOrModule2}}` | `{{Supporting / Generic}}` | `{{CanonicalConcept3}}` | {{Upstream/Downstream integration pattern}} |

## Module Context

| Item | Description |
| --- | --- |
| Target module | {{Module name}} |
| Module mission | {{What this module owns and why it exists}} |
| Public surface | {{API/commands/events exposed by this module}} |
| Out-of-module responsibilities | {{What this module explicitly does not own}} |

## Consuming-System Context

| Consumer System | Interaction | Contract Boundary | Failure/Trust Boundary |
| --- | --- | --- | --- |
| {{System A}} | {{How it uses this module}} | {{API/protocol/version boundary}} | {{error propagation, retry, ownership}} |
| {{System B}} | {{How it uses this module}} | {{API/protocol/version boundary}} | {{error propagation, retry, ownership}} |

## Architecture Goals

- {{Goal 1}}
- {{Goal 2}}
- {{Constraint}}

## Stakeholders and Concerns

<!-- How: Identify who needs this architecture view and which concern each view answers.
  Cover at least users, developers, maintainers, operators, and support when relevant.
  (→ SKILL: design-architecture-viewpoints) -->

| Stakeholder | Primary Concern | Viewpoint Needed | Design Response |
| --- | --- | --- | --- |
| {{Users / clients}} | {{capability, workflow, reliability}} | {{Context / Functional / Operational}} | {{how the architecture addresses it}} |
| {{Developers}} | {{module ownership, integration, testability}} | {{Functional / Development}} | {{how the architecture addresses it}} |
| {{Operators}} | {{deployment, observability, recovery}} | {{Deployment / Operational}} | {{how the architecture addresses it}} |

## Architecture Characteristic Derivation

<!-- How: Derive architectural characteristics from business/domain drivers before decomposing components.
  Keep only characteristics that materially influence structure; mark tactical-only concerns as Not-Architectural. -->

| Driver / Concern | Source | Explicit or Implicit | Composite Decomposition | ASR ID | Why Architectural (Structural Impact) | Target Quantum (`Q-ID`) |
| --- | --- | --- | --- | --- | --- | --- |
| {{Business driver or domain concern}} | {{story/stakeholder/domain}} | {{Explicit / Implicit}} | {{e.g. Agility -> deployability + testability + modularity}} | {{ASR-1 or Not-Architectural}} | {{How it changes boundaries, coupling, or topology}} | {{Q-01 / Cross-Quantum / N/A}} |

## Architecturally Significant Requirements

<!-- How: Extract quality and structural drivers before choosing patterns or technologies.
  Use measurable response measures; do not keep vague goals such as "fast" or "robust".
  (→ SKILL: apply-architectural-tactics + define-architectural-drivers) -->

| ASR ID | Quality / Driver | Target Quantum (`Q-ID`) | Source | Scenario (Source, Stimulus, Environment, Response, Measure) | Priority |
| --- | --- | --- | --- | --- | --- |
| ASR-{{n}} | {{Availability / Performance / Security / Modifiability / Testability / Usability / Constraint}} | {{Q-01 / Cross-Quantum}} | {{story/design/source}} | {{source; stimulus; environment; response; response measure}} | {{H/M/L value, H/M/L difficulty}} |

## Tactics and Tradeoffs

| ASR | Selected Tactic / Pattern | Why This Tactic | Sensitivity Point | Tradeoff Point | Risk / Non-Risk |
| --- | --- | --- | --- | --- | --- |
| ASR-{{n}} | {{tactic or pattern}} | {{why it satisfies the measurable scenario}} | {{decision variable that strongly affects outcome}} | {{quality attributes affected in opposite directions}} | {{risk or non-risk statement}} |

## Architecture Quanta

<!-- How: A quantum is the smallest independently deployable, functionally cohesive scope with its own
  characteristic profile. A monolith may legitimately be a single quantum (Q-01). -->

| Quantum ID (`Q-ID`) | Responsibility & Bounded Context | Deployment Unit | Owned Data / State | Static / Sync Dependencies | Characteristic Profile (`ASR IDs`) | Coupling / Collapse Note |
| --- | --- | --- | --- | --- | --- | --- |
| `Q-01` | {{Cohesive capability / context}} | {{Process / CLI / container / firmware image}} | {{Exclusive state / schema / none}} | {{Sync calls, shared DB, static libs}} | {{ASR-1, ASR-2}} | {{Why independent or what collapses it with peers}} |

## Px-SpecFlow Architecture-Oriented Coverage

Declare how this architecture design handles the architecture-oriented SPEC surfaces defined by Px-SpecFlow. Mark each concern as covered here, delegated to an existing document, deferred to a later SPEC doc, or not applicable.

| Surface | Gated CaTDD Lenses / Categories (`Source-of-Truth Gate`) | Handling | Follow-up Trigger |
| --- | --- | --- | --- |
| `README_UbiLang.md` | Normative vocabulary & concept invariants across `P0-P3` | {{covered/delegated/deferred/not applicable}} | {{When new core system concepts, bounded contexts, or normative terms are introduced}} |
| `README_UsageDesign.md` | `P0 Typical`, `P0 Edge`, `P0 Misuse`, `P3 DemoExample` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_ErrorDesign.md` | `P0 Misuse`, `P0 Fault`, `P2 Robust` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_ResourceDesign.md` | `P1 Capability`, `P1 Concurrency`, `P2 Performance`, `P2 Robust` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_StateDesign.md` or ArchDesign state chapter | `P1 State`, `P1 Interaction` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_PerfDesign.md` | `P2 Performance`, `P1 Capability` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_CompatDesign.md` | `P2 Compatibility`, `P2 Configuration` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_DiagnosisDesign.md` | `P2 Diagnosis` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_SecurityDesign.md` | `P2 Security`, `P1 Capability`, `P1 Interaction`, `P0 Misuse` | {{covered/delegated/deferred/not applicable}} | {{When to create or update}} |
| `README_ArchVerifyDesign.md` / `README_VerifyDesign.md` | Promoted `SysTesting`/`UserTesting` TPs & system `Arch-Fitness` | {{covered/delegated/deferred/not applicable}} | {{When verification topology, environments, or doubles change}} |

## View-Set Selection and Packaging

Select architecture views from stakeholder concerns before drawing diagrams. The outer template is view-set-neutral: choose the candidate view set (or justified hybrid) that best fits your domain rather than defaulting blindly to one notation.

### Candidate View-Set Comparison

| View Set | Typical Views | Pros | Cons | Applicable Scope |
| --- | --- | --- | --- | --- |
| **C4 (`Recommended starter`)** | System Context, Container, Component, plus optional Dynamic/Deployment | Fast to learn, minimal notation ceremony, aligns cleanly with Mermaid diagrams and modern repo/service boundaries | Less formal on hardware/RTOS allocation, data ownership topologies, and cross-cutting operational perspectives unless paired with explicit catalogs and views | Ordinary software-centric systems (CLIs, web backends, APIs, microservices, desktop/SaaS applications) |
| **Views & Beyond (Module / C&C / Allocation)** | Module (decomposition, uses, layered), Component-and-Connector (runtime processes, pipes, services), Allocation (deployment, install, work assignment) | Rigorous separation of static code, runtime interaction, and physical/team allocation; scales cleanly to complex multi-view architectures | Higher authoring discipline and terminology rigor; requires explicit cross-view correspondence discipline | Large or multi-team software platforms, safety/reliability-critical systems, and brownfield systems needing explicit static-vs-runtime-vs-allocation traceability |
| **Rozanski & Woods Viewpoints** | Context, Functional, Information, Concurrency, Development, Deployment, Operational + cross-cutting Perspectives (Security, Performance, Availability) | Strong coverage of information topology, concurrency, operations, and cross-cutting quality perspectives | Broader viewpoint catalog can become heavy for small single-service modules if every viewpoint is filled indiscriminately | Enterprise platforms, data-intensive systems, and operations-heavy services with rich non-functional perspectives |
| **Kruchten 4+1** | Logical, Process, Development, Physical, plus Scenarios (+1) | Intuitive 4-view structure anchored by concrete stakeholder scenarios that validate consistency across views | Less explicit about information/data schemas and modern cloud/deployment nuances without supplemental views | General-purpose object-oriented, service, or subsystem architectures where scenario walkthroughs drive stakeholder alignment |
| **Embedded / Digital-Media Pipeline-Hardware-RTOS** | Hardware/SoC Block & Bus Topology, RTOS Task/ISR/Core Allocation, Media Pipeline & Buffer Flow, Power/Clock/Boot State, Deployment/Firmware Image | Directly exposes MCU/SoC boundaries, DMA/cache coherency, RTOS scheduling, A/V buffer ownership, and real-time clock/sync budgets that C4 obscures | Domain-specific; unnecessary overhead for pure cloud/web CRUD applications | Embedded firmware, IoT/SoC devices, robotics, and real-time digital video/audio capture-decode-process-encode-render pipelines |

### Stakeholder-Concern-View Candidate Matrix

Record every candidate view before authoring diagrams. Every row with `Depth = none` `MUST` record an explicit `N/A because <reason>` exclusion rationale.

| View ID | View Name & Viewpoint | Target Stakeholders | Primary Concerns Answered | Depth (`none / overview / moderate / detailed`) | Packaging (`inline / linked-file`) | Excluded-View Rationale (`N/A because ...` when `none`) |
| --- | --- | --- | --- | --- | --- | --- |
| `V-01` | {{e.g. System Context / Module Decomposition}} | {{Users, Developers, Integrators}} | {{External actors, boundaries, module ownership}} | {{overview / moderate / detailed}} | `inline` | `N/A because selected` |
| `V-02` | {{e.g. Runtime / C&C / Media Pipeline}} | {{Developers, QA, Operators}} | {{Runtime data flow, processes, failure propagation}} | {{overview / moderate / detailed}} | {{inline / linked-file}} | `N/A because selected` |
| `V-03` | {{e.g. Deployment / Hardware-RTOS Allocation}} | {{Operators, SRE, Platform}} | {{Runtime placement, install units, hardware/node mapping}} | {{none / overview / moderate / detailed}} | {{inline / linked-file}} | {{N/A because <reason> when none}} |

### Packaging and Placeholder Discipline

- **Default Packaging (`inline`)**: Author every non-`none` view packet inline under `Architecture Views` inside `README_ArchDesign.md`.
- **Advisory Complexity Split Heuristics (`MAY` use `linked-file`)**: A project `MAY` split selected view packets into linked external files (for example `docs/arch/view-{{ViewID}}-{{slug}}.md` or sibling `README_ArchView_{{ViewID}}.md`) when any advisory complexity heuristic applies: (1) more than 4 selected views (`>4`) require `moderate` or `detailed` depth, (2) inline view packets would push `README_ArchDesign.md` past roughly 500 lines or degrade top-level navigation, or (3) multi-team ownership requires distinct teams to evolve separate views independently. These triggers are advisory heuristics, not rigid numeric mandates.
- **Mandatory Post-Split Structural Invariants (`MUST`)**: Whenever `linked-file` packaging is used, `README_ArchDesign.md` `MUST` remain the authoritative master index owning `Architecture Documentation Roadmap`, `View-Set Selection and Packaging` (with explicit relative links to every linked view-packet file), `Cross-View Element Correspondence`, and `Inter-View Consistency Checks`; every linked view-packet file `MUST` satisfy the identical 8-element View Packet schema below.
- **Placeholder Discipline (`MUST`)**: Omitted or inapplicable view sections `MUST` be written `N/A because <reason>` (never blank). Unknown architecture facts `MUST` be written `TBD by <owner/date or milestone>` (never blank or bare `TBD`).
- **Authoritative Linking Rule (`MUST`)**: Detailed API signatures, payload schemas, state transition tables, error tables, and test-point ledgers `MUST` link to authoritative `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md` surfaces rather than duplicating them inside architecture view packets.

## Architecture Views

Author one view-set-neutral View Packet per non-`none` row selected in `View-Set Selection and Packaging` (inline by default, or linked from the packet heading when `Packaging = linked-file`). Keep views high-level; detailed class, schema, and interface contracts belong in `README_DetailDesign.md`.

### View Packet {{V-01}}: {{View Name}} ({{Selected View Set / Viewpoint}})

- **Purpose & Intended Readers**: {{Who reads this view and which stakeholder concern / architectural question it answers}}
- **Primary Presentation**:

```mermaid
flowchart LR
  actor["{{Primary actor or upstream element}}"] --> module["{{Core architectural element}}"]
  module --> peer["{{Downstream element or external dependency}}"]
```

- **Notation Key**:
  - **Elements**: {{Solid rectangle = module/service/process/node; dashed subgraph = trust/quantum/hardware boundary}}
  - **Relationships**: {{Solid arrow = synchronous call / data transfer; dashed arrow = async event / control IPC / dependency}}
- **Element and Relationship Catalog**:

| Element / Relation | Type | Responsibility / Semantics | Owner / Quantum |
| --- | --- | --- | --- |
| `{{ElementA}}` | {{Module / Service / Process / Node / Task}} | {{Primary structural responsibility}} | {{Team / `Q-01`}} |
| `{{ElementA -> ElementB}}` | {{Sync API / Event / DMA / Dependency}} | {{Interaction semantics, protocol, or direction rule}} | {{Contract owner / `Q-01`}} |

- **Context**: {{What is inside this view boundary, what lies outside, and which external actors or sibling systems cross the boundary}}
- **Interface and Behavior Links**: {{Link authoritative `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md` sections; do NOT duplicate API schemas or state tables here}}
- **Variability Guide**: {{Variation points, supported options, and binding time, or `N/A because <reason>`}}
- **Rationale**: {{Key structural trade-offs and linked `ADR-*` / `ASR-*` IDs, or `TBD by <owner/date or milestone>`}}

### View Packet {{V-02}}: {{View Name}} ({{Selected View Set / Viewpoint}})

- **Purpose & Intended Readers**: {{Stakeholder audience and architectural question; when `Packaging = linked-file`, keep a one-line summary here and link the full 8-element packet file}}
- **Primary Presentation**:

```mermaid
flowchart TB
  trigger["{{Trigger or input}}"] --> runtimeElement["{{Runtime / allocation element}}"] --> target["{{Output, state, or deployment target}}"]
```

- **Notation Key**:
  - **Elements**: {{Box/subgraph notation semantics for this selected view}}
  - **Relationships**: {{Arrow/line notation semantics for this selected view}}
- **Element and Relationship Catalog**:

| Element / Relation | Type | Responsibility / Semantics | Owner / Quantum |
| --- | --- | --- | --- |
| `{{RuntimeElement}}` | {{Process / Thread / Task / Node}} | {{Runtime or allocation responsibility}} | {{Team / `Q-01`}} |

- **Context**: {{Scope boundary and external interactions for this view}}
- **Interface and Behavior Links**: {{Authoritative links to `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md`}}
- **Variability Guide**: {{Variation points and binding time, or `N/A because <reason>`}}
- **Rationale**: {{Linked `ADR-*` / `ASR-*` trade-off rationale, or `TBD by <owner/date or milestone>`}}

## Module Boundaries

| Module | Quantum (`Q-ID`) | Responsibility | Public Surface | Owned Data |
| --- | --- | --- | --- | --- |
| {{Module}} | {{Q-01}} | {{Responsibility}} | {{API/command/file}} | {{Data/state}} |

## Dependencies

| Dependency | Direction | Boundary Scope (`Intra-Quantum / Cross-Quantum`) | Reason | Risk |
| --- | --- | --- | --- | --- |
| {{Dependency}} | {{A -> B}} | {{Intra-Quantum / Cross-Quantum}} | {{Why needed}} | {{Risk or mitigation}} |

## Data Flow

```text
{{Input}} -> {{Component}} -> {{Output}}
```

## Cross-View Element Correspondence

Keep element identities explicitly traceable across all selected views so readers and reviewers can map static modules to runtime components, deployment units, and quanta without guesswork.

### Unified Cross-View Correspondence Table

| Canonical Concept / Module | Quantum (`Q-ID`) | Module / Static View Element | Runtime / C&C Element | Deployment / Install Unit | Other Selected View Element | Mapping Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `{{CanonicalConceptOrModule}}` | `Q-01` | `{{StaticModuleOrPackage}}` | `{{RuntimeProcessOrService}}` | `{{DeployUnitOrImage}}` | `{{HardwareNode / RTOS Task / N/A because ...}}` | {{1:1, 1:N, or N:M correspondence note}} |

### Supplementary Pairwise Correspondence Tables (Optional)

When a complex architecture contains dense many-to-many mappings (for example Module-to-RTOS-Task, Logical-Component-to-Hardware-Node, or Service-to-Data-Shard), you `MAY` add supplementary pairwise correspondence tables directly beneath the unified table rather than overloading a single cell.

## Inter-View Consistency Checks

<!-- How: Check that architecture views agree before detail design starts.
  Every external system should map to an interface; every logical component should map to a
  development module; every runtime process should map to deployment/operation evidence. -->

| Check | Result | Follow-up |
| --- | --- | --- |
| View Selection vs Stakeholders | {{every stakeholder concern maps to selected view depth or `N/A because ...` / gap}} | {{follow-up if any}} |
| View-Packet Notation & Catalog Consistency | {{every diagram symbol/arrow appears in Notation Key and Element and Relationship Catalog / gap}} | {{follow-up if any}} |
| Cross-View Correspondence Alignment | {{every element in selected views resolves in Unified Cross-View Correspondence Table / gap}} | {{follow-up if any}} |
| Context vs Functional | {{all external systems map to interfaces / gap}} | {{follow-up if any}} |
| Functional vs Development | {{components map to modules/packages / gap}} | {{follow-up if any}} |
| Functional vs Data Topology | {{owned data and read/write topology match quantum profiles / gap / N/A because ...}} | {{follow-up if any}} |
| Functional vs Concurrency | {{runtime execution maps to process/thread/task model / gap}} | {{follow-up if any}} |
| Concurrency vs Deployment | {{processes/tasks map to deployment nodes or runtime modes / gap}} | {{follow-up if any}} |
| Deployment vs Operational | {{deployment has monitoring, diagnosis, install, and recovery hooks / gap}} | {{follow-up if any}} |
| Deployment vs Team/Enterprise Standards | {{quantum/module ownership and repository/governance constraints align / gap / N/A because ...}} | {{follow-up if any}} |

## Embedded and Digital Media Architecture Points

Embedded software points:

- Hardware boundary: {{MCU/SoC/peripheral/driver boundary}}
- RTOS/task boundary: {{task/thread/ISR/timer ownership}}
- DMA/cache/bus path: {{DMA buffer, cache coherency, bus bandwidth risk}}
- Power/clock domain: {{sleep, wake, clock, reset, watchdog constraints}}

digital video/audio points:

- Media pipeline: {{capture/demux/decode/process/encode/render path}}
- Buffer topology: {{ring buffer, frame queue, audio queue, ownership handoff}}
- Format boundary: {{codec, sample format, pixel format, color space, container}}
- Sync boundary: {{PTS/DTS, clock source, A/V sync, jitter tolerance}}

## Key Decisions

<!-- How: Record architecture-significant choices (including architecture style/pattern selection when topology changes)
  at ADR quality. Use controlled modal vocabulary (MUST / MUST NOT / SHOULD) for compliance obligations.
  (→ SKILL: document-architectural-decisions) -->

| Decision ID | Status & Owner | Context & Forcing Conditions (`ASR / Q-ID`) | Alternatives & Criteria | Selected Decision (`MUST` / `MUST NOT` / `SHOULD`) | Consequences & Accepted Risks | Compliance / Fitness Link | Supersedes / Re-evaluate When |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `ADR-01` | {{Proposed / Accepted / Superseded}} ({{Owner}}) | {{Driver, ASR, or quantum constraint forcing choice}} | {{Candidate styles/patterns/options + criteria}} | {{Normative decision statement}} | {{Trade-off, cost, accepted risk}} | {{FF-01 / TP / CI gate / review}} | {{Supersedes: none; Re-evaluate when: condition}} |

## Architecture Fitness Functions

<!-- How: Connect every critical ASR and ADR to an objective integrity check.
  Route behavioral/envelope obligations to CaTDD P0/P1/P2/P3 TPs (owned by README_DetailVerifyDesign.md / README_ArchVerifyDesign.md),
  and keep structural/organizational checks as Non-TC Arch-Fitness so they are never forced into fake unit tests. -->

| Fitness ID | Governed `ASR / ADR / Q-ID` | Verification Route (`CaTDD P0/P1/P2/P3 TP` vs. `Non-TC Arch-Fitness: Static / Monitor / Chaos / Manual`) | Signal or Exact Predicate | Threshold / Pass Criterion | Check Point (`CI / HIL / Release / Review`) | Owner & Evidence Artifact |
| --- | --- | --- | --- | --- | --- | --- |
| `FF-01` | {{ASR-1 / ADR-01 / Q-01}} | {{e.g. Non-TC Arch-Fitness: Static-Analysis or CaTDD P2 Performance TP}} | {{Forbidden import cycle / latency / recovery time}} | {{Zero violations / source-backed bound}} | {{CI / HIL / Release}} | {{Owner + script/test/report path}} |

## Risks and Constraints

| Risk ID | Context (`ASR / Q-ID / ADR`) | Impact x Likelihood (`Uncertainty`) | Trend (`Improving / Stable / Degrading`) | Mitigation (`ADR / FF / TP`) | Owner & Status |
| --- | --- | --- | --- | --- | --- |
| `RISK-01` | {{Boundary, dependency, or unproven tech}} | {{H/M/L x H/M/L (Known / High-Unknown-Tech)}} | {{Improving / Stable / Degrading}} | {{ADR-01 / FF-01 / TP}} | {{Owner + Mitigated / Accepted / Open}} |

Constraints:

- {{Constraint}}
- {{Mitigation or follow-up}}

## Usage Example

Run from the repository root to instantiate this architecture template into a temporary file:

```bash
TMP_DOC="$(mktemp -d)/README_ArchDesign.md"
cp slashCommands/templates/README_ArchDesignTemplate.md "$TMP_DOC"
sed -n '1,100p' "$TMP_DOC"
```

Expected result: the temporary file shows architecture sections for `When, Where, and Why`, documentation roadmap, characteristic derivation, quanta, view-set selection and packaging, view-set-neutral 8-element view packets, boundaries, dependencies, data flow, cross-view element correspondence, ADR-grade decisions, fitness functions, and risks.

## Review Checklist

- `When, Where, and Why` applicability boundaries are respected (`README_ArchDesign.md` and any linked view-packet files live as committed `SPEC`, never under `.catdd/metaspec/`, and `architecture_scope: verification_only` does not create/update `README_ArchDesign.md`).
- `Architecture Documentation Roadmap` maps reader roles and questions to specific view packets and companion SPEC docs (aligned with project-root `README.md` `## SPEC Docs`).
- Architecture decisions are traceable to a user story or project constraint.
- Stakeholders and concerns map to the selected view set via `### Candidate View-Set Comparison` (5 view sets with Pros/Cons/Applicable Scope, C4 as recommended starter for ordinary software-centric systems) and `### Stakeholder-Concern-View Candidate Matrix` (depth `none`/`overview`/`moderate`/`detailed`, packaging `inline`/`linked-file`, and `N/A because <reason>` for excluded views).
- Architecture characteristics are derived from business/domain drivers, decomposed when composite, and filtered for structural significance before component decomposition.
- At least three ASRs use measurable quality-attribute scenario format and assign a target quantum (`Q-ID`) when architecture quality is in scope.
- Selected tactics trace to ASRs and expose sensitivity/tradeoff points.
- Architecture quanta (`Q-ID`) declare deployment units, owned state, static dependencies, and coupling/collapse boundaries.
- Every selected non-`none` view is authored as a view-set-neutral 8-element View Packet (Purpose & Intended Readers, Primary Presentation, Notation Key, Element and Relationship Catalog, Context, Interface and Behavior Links, Variability Guide, Rationale), inline by default or via `linked-file` packets indexed from `README_ArchDesign.md`.
- Placeholder discipline holds throughout: omitted sections use `N/A because <reason>` and unknown facts use `TBD by <owner/date or milestone>` (zero blank cells or bare `TBD`).
- Interface and behavior detail links to authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_ErrorDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` surfaces instead of duplicating them inside view packets.
- `Cross-View Element Correspondence` maintains the `Unified Cross-View Correspondence Table` (plus optional supplementary pairwise tables for complex many-to-many mappings) and aligns with `Inter-View Consistency Checks`.
- Px-SpecFlow architecture-oriented surfaces and their gated CaTDD `P0/P1/P2/P3` lenses are covered, delegated, deferred, or marked `N/A because ...`.
- Module boundaries and intra/cross-quantum dependencies are explicit enough for implementation and review.
- Key Decisions record ADR-grade context, alternatives, normative decision wording (`MUST` / `MUST NOT` / `SHOULD`), consequences, compliance/fitness links, and re-evaluation triggers.
- Architecture Fitness Functions route every critical ASR/ADR to either a CaTDD `P0/P1/P2/P3` TP or a `Non-TC Arch-Fitness` check with an owner and threshold.
- Architecture risks record impact, likelihood, uncertainty, trend, and mitigation links.

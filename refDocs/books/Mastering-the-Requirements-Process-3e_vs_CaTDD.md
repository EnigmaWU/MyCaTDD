# Mastering the Requirements Process (3e) vs. CaTDD

## Comparative Analysis and Requirements-Evolution Roadmap

This artifact compares Suzanne Robertson and James Robertson's *Mastering the Requirements Process: Getting Requirements Right, Third Edition* (the foundational book behind the **Volere** requirements method) with the current CaTDD methodology and `Px-SpecFlow` command system. It follows the practitioner-book comparative pattern established by [Fundamentals of Software Architecture (2e) vs. CaTDD](Fundamentals-of-Software-Architecture-2e_vs_CaTDD.md), connecting decades of industrial requirements engineering directly to AI-native specification governance and **CaTDD PRD support**.

Evidence sources:

- [source book][source-book]
- [PRD with LLMs vs. CaTDD synthesis](../papers/PRD_with_LLM_vs_CaTDD.md)
- [EPIC (2610.07534) vs. CaTDD](../papers/2610.07534_vs_CaTDD.md)
- [CaTDD method prompts](../../methodPrompts/)
- [CaTDD slash commands](../../slashCommands/)
- Current requirements and verification templates under [`slashCommands/templates/`](../../slashCommands/templates/)

[source-book]: <../epubs/Mastering the Requirements Process_ Getting Requirements Right.epub>

As a practitioner methodology book, Volere's models, templates, and heuristics reflect industrial consulting experience rather than randomized controlled trials. This analysis treats its mechanisms as high-leverage engineering structures and pairs them with empirical CodeAgent findings where relevant.

---

## 1. Executive Summary

If Mark Richards and Neal Ford's architecture book strengthens CaTDD's **`iWhyD`** layer, Robertson and Robertson's *Mastering the Requirements Process* is the definitive treatise for CaTDD's **`youWantR`** layer — especially when scaling from single issues/features to **multi-capability PRDs**.

CaTDD already excels downstream of a well-scoped User Story: it enforces `From / Given / When / Then / Counter` (`CaTDD-AC`), `AskWhy` provenance, the 7-class Ambiguity Smell Classifier, `README_UbiLang.md` normative language (`MUST` / `MUST NOT`), $1\text{ AC} : N\text{ TPs}$ defensive discovery, semantic `RED/GREEN`, and bounded review gates.

Where CaTDD's upstream requirements lane is still comparatively thin — and where Volere is uniquely strong — is the **pre-story discovery and partitioning chain** before a `todoUS` or `@[SUT]` boundary ever exists:

```text
Project Purpose (Purpose / Advantage / Measurement)
  -> Work Scope Context & Adjacent Systems
  -> Business Events & Non-Events (External + Time-Triggered)
  -> Business Use Case (BUC: the real work)
  -> Brown Cow Essence ("Thinking Above the Line": What-Now -> Future-What)
  -> Product Boundary & Product Use Case (PUC: what to automate)
  -> Atomic Requirement Triad (Description + Rationale + Fit Criterion)
  -> 10-Test Quality Gateway (rejecting solutions, gold plating & creep)
  -> Waiting Room (#26) & Ideas for Solutions (#27) separation
  -> CaTDD User Story / CaTDD-AC / @[SUT] / TP / TC
```

The recommended evolution for CaTDD (and specifically for **CaTDD PRD Support**) has four high-impact priorities:

1. **Treat a PRD as a "Requirements Knowledge Model" (`metaspec` graph of facts), never a monolithic Waterfall essay** (Volere Chapter 16 & Appendix D).
2. **Derive Product Use Cases (`PUC`) and `@[SUT]` boundaries from Business Events, Non-Events, and the Brown Cow Essence (`What` above the line)** so CodeAgents stop writing "Faux Agile" technical stories or perpetuating legacy fossils.
3. **Adopt Volere's Completeness Probes (`Non-Events` + `Data CRUD Matrix` + `Custodial Processes`) and Asymmetric Kano Priority (`Satisfaction` vs. `Dissatisfaction`)** to systematically prevent `Zero2Repo`'s 90–99% tail-rule omissions.
4. **Add Volere's two hygienic parking lots — `Waiting Room` (#26) and `Ideas for Solutions` (#27) — plus `Rabbit / Horse / Elephant` proportionality** so PRD analysis stays clean of premature `HOW` code while preserving deferred waves without "Markdown Madness."

---

## 2. What the Book Contributes

### 2.1 Knowledge Versus Specification (Appendix D & Chapter 16)

Volere draws a foundational distinction:

- **Requirements Knowledge Model**: the structured graph of facts, events, goals, terms, data classes, rules, and atomic obligations accumulated about the problem.
- **Specification Document**: merely one serialized view published from that knowledge model for a specific audience and project formality.

*"Think facts, not documents."* Different projects need different document views, but the underlying semantic links (`Project Goal <-> Business Event <-> BUC <-> PUC <-> Atomic Requirement <-> Fit Criterion <-> Test`) remain invariant.

### 2.2 Scope Trinity & PAM Goals (Chapter 3)

At Project Blastoff, **Scope**, **Stakeholders**, and **Goals** cannot be fixed in isolation; they iterate as an interdependent trinity:

- **Goals use the `PAM` triad**: **Purpose** (why we are doing this), **Advantage** (business benefit), and **Measurement** (quantified Fit Criterion proving the project goal itself succeeded).
- **Stakeholder Map**: extends far beyond end-users to include the Sponsor, Customer, Domain Experts, Inspectors/Regulators, Maintenance Technicians, **Adjacent Systems**, and **Negative Stakeholders** (people or adversaries who lose out or may misuse/resist the system).
- **Solution Constraints vs. Project Constraints**: separates hard design mandates (e.g., target hardware/OS) from schedule/budget bounds.

### 2.3 Work Scope Before Product Scope: `Business Event -> BUC -> PUC` (Chapters 4 & 8)

*"The 'System' Cannot Be Assumed."* Most failed PRDs start inside the software box. Volere starts outside:

1. **Work Scope**: a context diagram showing the business work surrounded by **Adjacent Systems** and boundary data flows.
2. **Business Event**: an external demand for service (an incoming data flow from an adjacent system) or a **Time-Triggered Event** (a scheduled/deadline instant arriving).
3. **Business Use Case (`BUC`)**: the entire end-to-end business response to one Business Event — bringing together *"all things that belong together"* regardless of internal department swim lanes.
4. **Product Use Case (`PUC`)**: the deliberate subset of the `BUC` chosen for software automation after weighing cost, value, and user experience.

### 2.4 The Brown Cow Model: "Thinking Above the Line" (Chapters 5 & 7)

Named after the elocution phrase *"How now brown cow"*, Volere maps four viewpoints across a horizontal abstraction line:

| Horizon | **HOW** (Below the Line: Physical / Technological) | **WHAT** (Above the Line: Essential Business Policy) |
| --- | --- | --- |
| **NOW** (Current) | **How-Now**: current people, screens, files, legacy scripts, and departmental swim lanes | **What-Now**: the pure, technology-neutral **Essence** of what the business actually needs to accomplish |
| **FUTURE** (Desired) | **Future-How**: the chosen new software/hardware product design and UX | **Future-What**: the desired future business policy and rules, still free of implementation bias |

Jumping straight from `How-Now` to `Future-How` copies legacy "technological fossils" into the new software and disguises premature implementation choices as requirements. Analysts must climb **above the line** (`How-Now -> What-Now -> Future-What`) before descending to `Future-How`.

### 2.5 "The Fit Criterion, Not the Description, Is the Real Requirement" (Chapter 12)

Every complete Volere requirement consists of an inseparable triad:

1. **Description**: the stakeholder's stated intent in natural language.
2. **Rationale**: *why* the requirement matters (exposing hidden assumptions and guiding design trade-offs).
3. **Fit Criterion**: the quantified, objective benchmark (time, range, decision table, error rate, compliance standard, or panel threshold) that proves a solution fits the requirement — *no more and no less*.

Functional Fit Criteria become the direct specification of **Test Cases**; Non-functional Fit Criteria quantify Volere's 8 NFR types (**Types 10–17**: *Look & Feel*, *Usability & Humanity*, *Performance*, *Operational & Environmental*, *Maintainability & Support*, *Security* [Access, Integrity, Privacy, Audit, Immunity], *Cultural*, and *Legal*).

### 2.6 The 12-Attribute Snow Card & Asymmetric Kano Value (Chapter 16)

Volere packages each atomic requirement as a **Snow Card** (Atomic Requirement Shell) with 12 traceable attributes:

- `Requirement #`, `Requirement Type` (1–27), `Event / BUC / PUC #`
- `Description`, `Rationale`, `Originator` (the named human stakeholder who owns the requirement)
- `Fit Criterion`
- **`Customer Satisfaction` (1–5)** (how happy if delivered) and **`Customer Dissatisfaction` (1–5)** (how unhappy/damaged if omitted!)
- `Priority`, `Conflicts` (other requirement IDs with incompatible Fit Criteria), `Supporting Materials`, and `History`

Separating Satisfaction from Dissatisfaction exposes baseline "must-be" obligations (e.g., `Sat = 1, Dissat = 5` for data durability or auth) that naive single-number "User Value" scoring systematically under-ranks.

### 2.7 The 10-Test Quality Gateway (Chapter 13)

Before any candidate requirement may enter the specification or developer backlog, it must pass the **Quality Gateway**:

1. **Within Scope?** (Inside the Work/Product boundary?)
2. **Relevant?** (Contributes to a stated Project Goal?)
3. **Complete?** (All required Snow Card attributes present?)
4. **Meaningful to Stakeholders?** (Unambiguous to its audience?)
5. **Testable Fit Criterion?** (Measurable and cost-effective to verify?)
6. **Consistent Terminology?** (Matches Section 4 Naming Conventions & Section 7 Data Dictionary?)
7. **Viable within Constraints?** (Feasible within technical, operational, and budget limits?)
8. **Requirement or Solution?** (Abstract need vs. premature technological choice?)
9. **Gold Plating?** (Essential value vs. nice-to-have ornament?)
10. **Requirements Creep?** (Legitimate discovery vs. unapproved scope expansion?)

### 2.8 Systematic Completeness Checks: Non-Events, CRUD & Custodial Processes (Chapter 17)

Instead of asking humans *"Did we forget anything?"*, Volere provides three deterministic completeness probes:

1. **Non-Events**: For every expected Business Event ("Customer pays invoice", "Device sends telemetry"), ask what must happen when the event **fails to occur** by its expected time condition ("Invoice overdue", "Watchdog heartbeat missing").
2. **Event-to-Data CRUD Matrix**: Cross-check Business Events against every Data Dictionary entity/class (`Create`, `Reference`, `Update`, `Delete`). Every stored data class **must** at minimum be Created and Referenced; empty cells expose missing events and stories.
3. **Custodial Processes**: Distinguish **Fundamental Processes** (core product value) from **Custodial Processes** (creating, updating, archiving, or migrating reference/configuration data needed for fundamental processes to work).

### 2.9 Proportional Formality (`Rabbit / Horse / Elephant`) & Breakout Thresholds (Chapters 2 & 9)

Volere explicitly rejects one-size-fits-all documentation ceremony:

- **Rabbit Projects** (small, low-risk, co-located iterative): wall sketches, brief blastoff, user stories derived directly from BUCs (`I-4`), informal Quality Gateway during story review.
- **Horse Projects** (medium risk/complexity): recorded blastoff, BUC/PUC scenarios, selective data models, 2–3 person Quality Gateway.
- **Elephant Projects** (safety-critical, regulated, distributed, or outsourced): full 27-section Volere specification, formal inspections, complete atomic traceability.

Across **External**, **Iterative**, and **Sequential** strategies (Chapter 9), transitions are governed by **Breakout Conditions**: *"Requirements knowledge is sufficient — and no more than is needed — to enable you to break out to the next activity."*

### 2.10 Hygienic Parking Lots in the 27-Section Template (Chapters 16–17 & Appendix A)

Volere's **Project Issues (Sections 18–27)** solve four chronic PRD pollution problems:

- **Section 18 (`Open Issues`)**: unresolved questions tracked explicitly rather than hidden in prose.
- **Section 20 (`New Problems`) & Section 22 (`Migration`)**: side-effects the new product may inflict on existing users/installed systems, plus data migration obligations.
- **Section 26 (`Waiting Room`)**: valid requirements intentionally deferred to future releases/waves so they are neither lost nor allowed to bloat the current cycle.
- **Section 27 (`Ideas for Solutions`) + `Technological Requirements`**: premature design sketches or implementation ideas captured during stakeholder interviews, quarantined *outside* Section 9 Functional Requirements so `WHAT` stays unpolluted while `HOW` hints remain available to architects later.

---

## 3. Structural Taxonomy: Volere vs. CaTDD

```text
┌──────────────────────────────────────────────────────────────────────────┐
│      Mastering the Requirements Process / Volere (3e, Robertson)         │
├──────────────────────────────────────────────────────────────────────────┤
│  Volere Requirements Knowledge Model (Facts, Not Monolithic Prose):      │
│    • Drivers (1-2): PAM Goals + Stakeholder Map (incl. Negative/Adjacent)│
│    • Constraints (3-5): Mandated Constraints + Glossary + Facts/Rules    │
│    • Work -> Product (6-9): Business Events (+ Non-Events) -> BUC        │
│      -> Brown Cow Essence (Above the Line) -> PUC + Data Dictionary/CRUD │
│    • NFR Types (10-17): Look/Feel, Usability, Perf, Ops, Maint,          │
│      Security (Access/Integrity/Privacy/Audit/Immunity), Cultural, Legal │
│    • Atomic Snow Card: Description + Rationale + Fit Criterion           │
│      + Originator + Sat/Dissat (1-5) + Conflicts                         │
│    • Governance: 10-Test Quality Gateway + Rabbit/Horse/Elephant         │
│    • Project Issues (18-27): Open Issues, New Problems, Migration,       │
│      Waiting Room (#26), Ideas for Solutions (#27)                       │
└────────────────────────────────────┬─────────────────────────────────────┘
                                     │ Complementary Lifecycle Mapping
                                     ▼
┌──────────────────────────────────────────────────────────────────────────┐
│                          CaTDD & Px-SpecFlow                             │
├──────────────────────────────────────────────────────────────────────────┤
│  metaspec + SPEC = youWantR + iWhyD + aiHowC:                            │
│    • Context & Lexicon: projectContext.md + README_UbiLang.md            │
│    • Intake & Archive: pendingNews/ -> analyzedNews/ (+ Chat History)    │
│    • Story & Ledger: todoUS/doingUS/doneUS + README_UserStories.md       │
│    • CaTDD-AC: From (Rule/Example/AskWhy) / Given / When / Then / Counter│
│    • Design Routing (iWhyD): README_Arch/Usage/Detail/State/Perf/        │
│      Security/Error/Resource/Compat/DiagnosisDesign.md                   │
│    • Verification (aiHowC): README_DetailVerifyDesign.md (TP Ledger)     │
│      -> US/AC/TP/TC Living Skeletons -> RED -> GREEN                     │
│    • Gates: AST Smell Classifier + Stage 1/2 EPIC + ONE-MORE-THING       │
└──────────────────────────────────────────────────────────────────────────┘
```

---

## 4. SAME Analysis: Where Volere and CaTDD Converge

### 4.1 Rationale Is Mandatory (`Rationale` == `From` + `AskWhy`)

Volere insists a requirement without a `Rationale` hides assumed solutions and breaks maintenance; CaTDD's `CaTDD-AC` Evidence Gate requires every AC to resolve at least one source-backed `Rule` or `Example` under `From`, halting with `AskWhy` when both are missing.

### 4.2 Quantified Fit Criteria == Observable Test Oracles

Volere's famous maxim — *"The fit criterion, not the description, is the real requirement"* — is the exact upstream twin of CaTDD's rule that every `CaTDD-AC` `THEN` clause and every `TP` in `discovery_ledger` must state a source-backed **Observable Oracle** (numeric budget, decision predicate, or exact state transition), flagging subjective adjectives via `SMELL-BOUND`.

### 4.3 "Knowledge, Not Static Documents" == `metaspec` + Comment-Alive `SPEC`

Volere separates the underlying **Requirements Knowledge Model** from any single printed template; CaTDD separates `metaspec` workflow artifacts from `SPEC = youWantR + iWhyD + aiHowC` and embeds living `US/AC/TP/TC` design comments directly inside test files.

### 4.4 Terminology & Modal Discipline

Volere's Section 4 (*Naming Conventions and Terminology*), Section 7 (*Data Dictionary*), and Chapter 17 rule (`"shall"` for mandatory vs. `"should"` ambiguity) align directly with CaTDD's `README_UbiLang.md`, `Input and Output Dictionary`, and `SMELL-MODAL` (`MUST` / `MUST NOT` / conditional `SHOULD` / `MAY`).

### 4.5 Separating `WHAT` from Premature `HOW`

Volere's Brown Cow Model ("Thinking Above the Line") and Quality Gateway Test #8 (*Requirement or Solution?*) match CaTDD's strict separation between `youWantR` (behavioral story/ACs) and `iWhyD` (`SPEC_takeArchDesign` / `SPEC_takeDetailDesign`), as well as EPIC's `C1 Scope Discipline`.

### 4.6 Misuse Cases & Negative Stakeholders == CaTDD `P0 Misuse` & `P2 Security`

Volere Chapter 3 (*Negative Stakeholders*) and Chapter 6 (*Misuse Cases and Negative Scenarios*) directly anticipate CaTDD's `P0 Misuse` caller violations, `P2 Security` threat boundaries, and the grounded misuse-case intermediates validated in `arXiv:2610.03820v1`.

---

## 5. DIFF Analysis: Where the Book and CaTDD Are Complementary

| Dimension | Volere (*Mastering the Requirements Process, 3e*) | CaTDD & `Px-SpecFlow` |
| --- | --- | --- |
| Primary Lifecycle Span | Upstream problem scoping, work investigation, product boundary, and specification quality | Story readiness through architecture/detail design, `US/AC/TP/TC` test skeletons, `RED/GREEN` code, and CI closure |
| Boundary Discovery | Explicit `Work Scope -> Business Event -> BUC -> Brown Cow Essence -> PUC` | Starts at Story / `@[SUT]` level; lacks an explicit `Work Scope -> Product Scope` derivation step for large PRDs |
| Completeness Discovery | **Non-Events**, **Event-to-Data CRUD Matrix**, **Custodial Processes**, and Types 10–17 NFR checklist | **P0/P1/P2/P3 Sweeps**, Example Mapping, OOPSI, and Business Rules Taxonomy at the feature/SUT level |
| Priority Model | Asymmetric Kano-style **`Satisfaction (1–5)` + `Dissatisfaction (1–5)`** + multi-factor weights | Symmetric `(BV + UV) / (Cost + Risk)` formula in `SpecTodoUserStoryTemplate.md` |
| Deferred & Solution Ideas | First-class **`Waiting Room` (#26)** and **`Ideas for Solutions` (#27)** + `Technological Requirements` | `Non-goals` and `Sub-UserStory Candidates` per story; lacks a PRD-wide `Waiting Room` or `Solution Ideas` quarantine |
| Conflict Detection | Explicit Snow Card `Conflicts` field + systematic same-data / same-scale Fit Criterion clash scan (Ch 17) | Handled reactively via `ONE-MORE-THING` or `VIOLATED` in `Cross-Artifact Semantic-Delta Matrix` |
| Side-Effect & Migration Risks | Explicit **Section 20 (`New Problems`)** & **Section 22 (`Migration`)** | Covered only if a story happens to trigger `README_CompatDesign.md` |
| Ceremony Scaling | Explicit **`Rabbit / Horse / Elephant`** profiles + Chapter 9 **Breakout Conditions** | Implicit lane choice (`Issue` / `Feature` / `UserStory`); lacks explicit formality profiles for PRD scale |
| Executable Verification | Stops at prose/table `Fit Criteria` and human `Quality Gateway` inspection | Compiles obligations into comment-alive `US/AC/TP/TC` code, `Semantic Falsification Gate`, and `Anti-Test-Theater` |

---

## 6. Current Gaps in CaTDD Exposed by Volere (Especially for PRD Support)

1. **Jumping Straight to `PUC` / `SUT` Without `Business Event -> BUC` Framing**: When given a messy PRD draft, an LLM will immediately mirror whatever UI screens or legacy tables the author mentioned (`How-Now -> Future-How`) unless forced above the Brown Cow line (`What-Now -> Future-What`) to ask what **Business Event** triggered the work and where the **Product Boundary** actually belongs.
2. **Missing Document-Wide Completeness Probes (`Non-Events`, `CRUD`, `Custodial`)**: Per-story Example Mapping finds edge cases *inside* a known story, but cannot detect an entire **missing story** where a data entity is created in Story 1, referenced in Story 3, and never updated, expired, or cleaned up — or where an expected external event never arrives (`Non-Event`).
3. **Symmetric Priority Under-Ranks High-Dissatisfaction Baseline Obligations**: In `(BV + UV) / (Cost + Risk)`, unglamorous custodial, compliance, idempotency, or security requirements often receive moderate `UV` scores even when omitting them causes catastrophic `Dissatisfaction = 5`.
4. **No Safe Quarantine for Premature `HOW` Ideas in Stakeholder PRDs**: Real-world PRDs constantly mix true business requirements (`youWantR`) with stakeholder implementation suggestions (*"use Redis pub/sub"*, *"add a `retry_count` column"*). Without Volere Section 27 (`Ideas for Solutions`), agents either treat those hints as hard requirements ("Faux Agile") or discard valuable domain hints completely.
5. **No Explicit Conflict Matrix Across Sibling Stories**: In a multi-story PRD, Slice A's latency Fit Criterion and Slice B's synchronous audit-encryption Fit Criterion can directly conflict on the same data flow unless cross-checked by shared data and measurement scale (Chapter 17).

---

## 7. What CaTDD May Learn from the Book (Concrete Refinements)

### Refinement 1: Model Analyzed PRDs on the Volere "Requirements Knowledge Model"
Instead of treating a PRD as flat prose, structure CaTDD's analyzed PRD artifact around compact, linked Volere-inspired knowledge tables:
- **PAM Project Goals** (`Purpose | Advantage | Measurement Fit Criterion`)
- **Work Context & Adjacent Systems** (including `Negative Stakeholders` for Misuse/Security)
- **Business Event & Non-Event Partition Table** (`Event ID | External / Time / Non-Event | BUC Essence | Chosen PUC Automation Scope`)
- **Atomic Obligation & Fit Criterion Ledger** (`ID | Type | BUC/PUC | Description | Rationale | Fit Criterion | Originator | Sat/Dissat | Conflicts | Disposition`)

### Refinement 2: Add the "Brown Cow Essence & Solution Quarantine" Step (`Section 27`)
During PRD analysis, classify every statement in the raw PRD across the Brown Cow line:
- True essential obligations (`Future-What`) $\rightarrow$ become `youWantR` User Stories & `CaTDD-AC`s.
- Legacy procedural artifacts (`How-Now`) $\rightarrow$ abstracted upward to essence so legacy fossils are not copied into the new codebase.
- Premature implementation sketches (`Future-How` suggestions in the PRD) $\rightarrow$ quarantined into a **`## Candidate Solution Ideas & Technological Constraints (For iWhyD)`** section (Volere Section 27) and routed as *non-binding candidate inputs* to `SPEC_takeArchDesign` / `SPEC_takeDetailDesign`!

### Refinement 3: Run Volere's Three Completeness Probes Before Freezing the PRD Story DAG
Before finalizing the Requirement Dependency DAG in PRD analysis, run Chapter 17's three deterministic checks:
1. **Non-Event Sweep**: Every external/stateful Business Event is checked for its timeout/absence `Non-Event`.
2. **Data Dictionary CRUD Matrix**: Every domain entity in the PRD Data Dictionary is checked across `C / R / U / D`; missing `C` or `R` (or unowned `U`/`D`) surfaces an explicit `Pink Question` or missing story slice.
3. **Custodial & Migration Check (Section 20 & 22)**: Check whether configuration/reference data maintenance, backward migration, or `New Problems` inflicted on existing workflows require dedicated slices or `README_CompatDesign.md`.

### Refinement 4: Adopt Volere's `Waiting Room` (#26) for Wave $2..K$ Slice Hygiene
Name the unmaterialized Wave $2..K$ and out-of-appetite backlog inside the analyzed PRD artifact the **PRD Waiting Room / Planned Waves** (inspired by Volere Section 26 + `FeatureLoop` waves): every deferred obligation retains its `ID`, `Originator`, `Rationale`, `Fit Criterion`, and `Sat/Dissat` score, achieving **100% clause conservation** (`Zero2Repo`) with **zero `todoUS/` Markdown flood** (Böckeler & Zaninotto).

### Refinement 5: Enrich Story/Slice Prioritization with `Originator`, `Conflicts`, and `Dissatisfaction`
- Record `Originator` (who can answer `ONE-MORE-THING` / `AskWhy` for this obligation) and `Conflicts` (competing obligations sharing data or Fit Criterion scales).
- When scoring PRD slices, check **Dissatisfaction / Failure Penalty** alongside Business/User Value so high-dissatisfaction baseline invariants (`Dissat = 5`) cannot be accidentally deferred behind low-penalty cosmetic features.

### Refinement 6: Embed `Rabbit / Horse / Elephant` Formality Profiles + Breakout Thresholds
Scale CaTDD intake and PRD ceremony explicitly by project/change profile:
- **Rabbit** (single small bug or reversible tweak): bypass PRD commands entirely $\to$ `SPEC_importIssue` / `SPEC_importFeature`.
- **Horse** (typical multi-story feature epic or internal product PRD): lightweight Blastoff (`PAM` + boundary), Event/CRUD check, `Waiting Room` waves, Wave-1 `todoUS` generation.
- **Elephant** (safety-critical, embedded HIL, regulated compliance, or multi-team greenfield PRD): full NFR Types 10–17 + `HiddenLens` sweep, formal conflict audit, mandatory `SPEC_takeArchDesign` + `README_*Design.md` surfaces.

---

## 8. Beyond the Book: Deeper Insights for AI-Native CaTDD

### 8.1 Why LLMs Hallucinate Requirements: They Lack the Brown Cow Line
LLMs trained on repositories and issue trackers overwhelmingly see `How` (code, schemas, UI components) paired with `How` descriptions. When given a noisy PRD describing today's manual spreadsheet workflow (`How-Now`), an unguided LLM faithfully builds a digital clone of the broken spreadsheet (`Future-How`). Volere's **Brown Cow "Thinking Above the Line"** gives CodeAgents an explicit cognitive operator: *strip current physical mechanisms first, state the essential business policy (`What`), and only then bound the product (`PUC`)*.

### 8.2 Volere Stops at Prose Fit Criteria; CaTDD Compiles Fit Criteria into Living Code
Volere's biggest historical limitation in human-only teams is **post-handoff decay**: Snow Cards and 27-section Word/Confluence specifications drift once coding starts. CaTDD closes Volere's loop permanently by compiling `Description + Rationale + Fit Criterion` into `US / CaTDD-AC / TP / TC` living comments inside executable test files (`Spec-Anchored` governance).

### 8.3 Combining Volere's `Quality Gateway` with EPIC & AST Smells Creates a Complete Pre-Code Firewall
Notice how the three lenses interlock with zero redundancy:
- **Volere Quality Gateway (Ch 13)** asks: *Are we solving the right business problem at the right product boundary without gold-plating or premature solutioning?*
- **EPIC (`arXiv:2610.07534`)** asks: *Is the Spec + Plan + Tasks artifact set coherent, singular, and semantic-delta-preserving for an agent?*
- **CaTDD AST + Discovery Gate** asks: *Is every surviving obligation free of lexical ambiguity smells and backed by defensive TPs and a valid `RED` assertion?*

---

## 9. Impact on Our Upcoming "CaTDD Support PRD" Design

Reading *Mastering the Requirements Process (3e)* alongside the 9 LLM papers sharpens our PRD architecture in three concrete ways:

1. **Validates the `PRD` Noun Over `ProductSpec`**: In Volere, a specification is only a view over the **Requirements Knowledge Model**, and separating *Requirements* (`What` above the line = `youWantR`) from *Ideas for Solutions* (`Section 27` = `iWhyD` candidates) is sacred. Naming the intake/analysis object **`PRD`** (and never `ProductSpec`) honors both `README_UbiLang.md` (`SPEC = youWantR + iWhyD + aiHowC`) and Volere's core boundary.
2. **Gives the Analyzed PRD Artifact a Battle-Tested Internal Structure**: Instead of inventing an ad-hoc PRD summary format in `<metaspec_root>/analyzedNews/*-PRD.md`, we can structure its macro ledger around condensed Volere high-signal sections:
   - `1. PAM Goals & Formality Profile (Rabbit / Horse / Elephant)`
   - `2. Work Context, Stakeholders & Adjacent Systems (incl. Negative Stakeholders)`
   - `3. Domain Glossary & Data Dictionary + Event-CRUD Completeness Matrix`
   - `4. Business Events, Non-Events & Brown Cow PUC Partition`
   - `5. Atomic PRD Obligation & Fit Criterion Ledger (100% Clause Conservation + Conflicts)`
   - `6. NFR & Hidden-Assumption Sweep (Volere Types 10–17 x HiddenLens 6 Axes)`
   - `7. Requirement Dependency DAG: Wave 1 Materialized vs. Section 26 Waiting Room (Waves 2..K)`
   - `8. Section 27 Quarantine: Candidate Solution Ideas & Brownfield Touchpoints (Routed to iWhyD)`
   - `9. Mandatory ## Chat History`
3. **Reinforces Progressive Wave Slicing (`Chapter 9 Iterative Breakout + Section 26 Waiting Room`)**: Volere explicitly warns *"Write fewer requirements"* upfront in iterative projects — capture the big-picture Business Events and Knowledge Model index first, formalize detailed Snow Card / User Story Fit Criteria **only** for the current breakout wave, and hold later waves in the `Waiting Room`.

---

## 10. Risks and Anti-Patterns When Borrowing from Volere

1. **Do NOT Import All 27 Volere Sections Verbatim into Markdown**: Forcing a developer or CodeAgent to fill out 27 heavyweight sections (`10a..17b`, Function Point tables, etc.) for a `Horse`-sized project would recreate exact "Markdown Madness" (`Verschlimmbesserung`). Use Volere's 27 types as a **compact sweep checklist**, emitting sections only where source obligations or blocking `Pink Questions` exist.
2. **Do NOT Force Function Point Counting (Appendix C) onto CodeAgents**: Story/wave sizing in CaTDD is better served by dependency coupling, functional-area count, scenario count, and `Sat/Dissat` + Cost/Risk trade-offs than traditional IFPUG function-point arithmetic.
3. **Do NOT Treat Snow Cards as a Fourth Competing Ledger**: Snow Card attributes (`Rationale`, `Originator`, `Fit Criterion`, `Conflicts`) should enrich the PRD Obligation Ledger and `SpecTodoUserStoryTemplate.md` (`From`, `THEN`, `Priority`), **never** spawn a separate per-requirement `.md` file swarm.

---

## 11. Synthesis

| Dimension | *Mastering the Requirements Process (3e)* | CaTDD |
| --- | --- | --- |
| Core value | Discovering the *right* business problem, Product Boundary, and testable Fit Criteria | Governing the *right* execution from verified intent through `RED/GREEN` tests to code |
| Strongest contribution | Brown Cow Essence, `Event -> BUC -> PUC`, Fit Criteria, Quality Gateway, Non-Events/CRUD, `Waiting Room` (#26) & `Solution Ideas` (#27) | Comment-alive `US/AC/TP/TC` skeletons, `TestEvidenceChain`, `Semantic Falsification Gate`, `Px-SpecFlow` |
| Main limitation | Stops at pre-code human documents; vulnerable to post-handoff spec rot | Assumes the Product/SUT boundary is nearly known; lacked document-wide event/CRUD/essence partitioning for large PRDs |
| Combined power | **Volere ensures the PRD asks for the right product with zero dropped events/fit criteria; CaTDD ensures the CodeAgent builds and proves it slice by slice without drift.** |

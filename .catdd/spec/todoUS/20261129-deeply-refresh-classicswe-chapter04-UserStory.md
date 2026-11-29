# Deeply Refresh Chapter 04 `applyClassicSWE` From Classical References

> **Story ID:** US-catddMaintainer-refreshClassicSweChapterFromRefDocs | **State:** todo | **Priority:** P0
> **StoryIdAlias:** US-261129.170031
> **CreatedAt:** 2026-11-29T17:00:31+08:00
> **Source:** `.catdd/spec/analyzedNews/20261129-deep-refresh-action-chapters04-05-refdocs-Issue.md`
> **Related Closed Story:** `US-catddMaintainer-syncBilingualActionBookAndPdfs`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Story Statement

**As a** CaTDD maintainer and reader of the classical software-engineering
chapter,
**I want** Chapter 04 to synthesize the distinctive insights of the declared
classical reference corpus into a source-traced account of TDD, BDD, DDD,
architecture, and living documentation,
**So that** the chapter becomes a deep, insightful foundation for CaTDD rather
than a structural recap that barely changes when the reference collection grows.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Improve Chapter 04 using the classical corpus, without changing Chapter 05 or method/command semantics |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | New source-to-claim ledger rows, changed chapter prose, structural parity, and fresh PDF provenance |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | RULE/EX/CEX rows and P0 Typical/Edge/Misuse/Fault ACs |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Every AC cites `RULE-*` from the developer decision or `EX-*` from the imported issue |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Local reference corpus, current five-chapter structure, renderer, and source-trace ledger |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | See Story Completion Conditions |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | New Story ID and alias are unique; AC IDs use the alias and category |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | Candidate A and hybrid synthesis were explicitly selected |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | Chapter 04 only; the Chapter 05 refresh is a separate story |
| Ready decision | Stage 1 Sufficiency Gate | Ready | Deep classical refresh has explicit outputs and bounded scope |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 9 | The book is a public explanation of CaTDD's classical foundation. |
| User Value | 9 | Readers gain a genuinely deeper synthesis rather than a superficial list. |
| Cost / Effort | 7 | Multiple book-length sources must be distilled and the chapter/PDF revised. |
| Risk / Complexity | 6 | Classical/LLM-era boundary and citation integrity are easy to blur. |

**Priority Score:** (9 + 9) / (7 + 6) = **1.38** | **Priority:** P0

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-refreshClassicSweChapterFromRefDocs` | Deeply refresh Chapter 04 from classical references | Imported issue |
| Blue Rule | `RULE-101` | Review all 14 relevant classical PDFs and the architecture comparison record. | No quota; every material insight or exclusion is dispositioned |
| Blue Rule | `RULE-102` | Chapter 04 remains ClassicalSWE: pre-2023 concepts/methods independent of LLM/Agent methods. | Developer decision |
| Blue Rule | `RULE-103` | Use thematic synthesis, not one mandatory subsection per source. | Candidate A |
| Blue Rule | `RULE-104` | Maintain a source-to-claim insight ledger with CaTDD relation and chapter placement. | Developer chose hybrid |
| Blue Rule | `RULE-105` | Capture method/command refinement opportunities as data only; do not edit those layers. | Deferred follow-up decision |
| Blue Rule | `RULE-106` | English is canonical; Chinese is translated from final English; PDFs are regenerated. | Existing bilingual book contract |
| Green Example | `EX-101` | Integrate architecture-characteristic scoping, architecture quanta, ADR durability, and fitness functions into the architecture discussion. | Fundamentals of Software Architecture record |
| Green Example | `EX-102` | Distinguish TDD proof, BDD behavior specification, DDD domain modeling, and living documentation by the engineering question each answers. | Classical corpus |
| Green Example | `EX-103` | A claim row names the source, insight, confidence, CaTDD relevance, chapter location, and optional method/command implication. | Insight ledger |
| Green Counter-Example | `CEX-101` | Add citations or headings without changing the explanatory synthesis. | Rejected shallow refresh |
| Green Counter-Example | `CEX-102` | Treat LLM-era Agentic methodology as ClassicalSWE because a recent book explains an older method. | Rejected era confusion |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
    A[Classical reference records] --> B[Extract candidate insights]
    B --> C{Relevant and era-valid?}
    C -- No --> D[Record exclusion rationale]
    C -- Yes --> E[Assign theme and confidence]
    E --> F[Write source-to-claim ledger row]
    F --> G[Integrate thematic synthesis into Chapter 04]
    G --> H[Record method/command opportunity if any]
    H --> I[Translate finalized English]
    I --> J[Validate structure and source trace]
    J --> K[Regenerate and inspect PDFs]
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | Some sources may duplicate an insight, while others may challenge it. | Resolved: consolidate convergence and record tension explicitly in the ledger. |
| 2 | A source may be irrelevant to Chapter 04. | Resolved: record source-level exclusion rationale; do not force a citation. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Classical reference set | input | 14 PDFs + architecture comparison Markdown | yes | Current local files in `refDocs` | Maintainer | Chapter 04 refresh | Every source considered; material/excluded disposition recorded |
| Reference insight ledger | output | Markdown table | yes | Stable insight IDs, source, claim, theme, confidence, location, implications | Maintainer | Chapter update and future issue | Every chapter claim maps to at least one row |
| English Chapter 04 | output | Markdown | yes | Existing chapter identity and five-chapter structure | Maintainer | Chinese translation/PDF | Source trace and era review |
| Chinese Chapter 04 | output | Markdown translation | yes | Final English as sole source | Maintainer | PDF | Heading/code/command/semantic parity |
| Method/command opportunity rows | output | Markdown notes | yes | Candidate implication only; `adopt/defer/reject` evidence | Maintainer | Future issue | No direct `methodPrompts`/`slashCommands` edits in this story |
| Fresh PDFs | output | PDF binaries | yes | Generated directly from finalized Markdown | Renderer | Reader | Source digest, text, glyph, font, and visual inspection |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261129.170031-AC-Typical-01: Deepen the TDD/BDD/DDD Foundation

- **FROM**
  - **Example:** `EX-102`
  - **Rule:** `RULE-101`, `RULE-103`
- **GIVEN** the finalized classical reference corpus and the current Chapter 04
- **WHEN** the maintainer synthesizes the foundational TDD, BDD, and DDD material
- **THEN** the chapter `MUST` explain the distinct problem each discipline solves, their limitations, and why CaTDD combines rather than replaces them
- **COUNTER** Adding definitions or citations without changing the explanations `MUST NOT` count as a deep refresh

#### US-261129.170031-AC-Typical-02: Integrate Architecture and Living-Documentation Insight

- **FROM**
  - **Example:** `EX-101`
  - **Rule:** `RULE-101`, `RULE-103`
- **GIVEN** the architecture, C4, model-based architecture, and living-documentation references
- **WHEN** Chapter 04 describes how classical engineering becomes verification practice
- **THEN** it `MUST` integrate architecture characteristics, scoped quality decisions, ADR-grade rationale, fitness functions, architectural views, and living evidence where those sources materially strengthen the argument
- **COUNTER** Listing book titles without connecting their ideas to CaTDD `MUST NOT` be accepted

#### US-261129.170031-AC-Typical-03: Maintain Source-to-Claim Traceability

- **FROM**
  - **Example:** `EX-103`
  - **Rule:** `RULE-101`, `RULE-104`
- **GIVEN** all candidate insights extracted from the classical corpus
- **WHEN** the chapter is finalized
- **THEN** a `devBooks/README_ReferenceInsightLedger.md` row `MUST` name the source, insight, confidence, Chapter 04 location, and relation to CaTDD; every source `MUST` be either materially used or explicitly excluded with rationale
- **COUNTER** A numeric citation quota or a rowless bibliography `MUST NOT` substitute for source-to-claim traceability

#### US-261129.170031-AC-Typical-04: Harvest Method and Command Refinement Candidates

- **FROM**
  - **Example:** `EX-103`
  - **Rule:** `RULE-105`
- **GIVEN** reference-derived insights that suggest changes to `methodPrompts/` or `slashCommands/`
- **WHEN** the chapter refresh is analyzed
- **THEN** each candidate `MUST` be recorded with source evidence, intended owner layer, expected benefit, risk, disposition, and future-issue eligibility
- **COUNTER** Directly editing method or command semantics inside this book-refresh story `MUST NOT` occur

#### US-261129.170031-AC-Typical-05: Synchronize Chinese and Publish Fresh PDFs

- **FROM**
  - **Example:** `EX-101`, `EX-102`
  - **Rule:** `RULE-106`
- **GIVEN** finalized English Chapter 04
- **WHEN** publication artifacts are produced
- **THEN** Chinese Chapter 04 `MUST` be translated from final English and both PDFs `MUST` be regenerated, source-digest verified, and visually inspected
- **COUNTER** Independently researching Chinese text or retaining stale PDFs `MUST NOT` be accepted

### Edge (ValidFunc)

#### US-261129.170031-AC-Edge-01: Consolidate Converging and Conflicting Sources

- **FROM**
  - **Example:** `EX-101`, `EX-102`
  - **Rule:** `RULE-103`, `RULE-104`
- **GIVEN** two or more references that support the same insight or disagree in context
- **WHEN** the maintainer prepares thematic prose
- **THEN** convergence `MUST` be consolidated without duplicate filler, and conflict `MUST` be represented with source/context-specific qualification
- **COUNTER** Sequential source-by-source summaries that repeat the same idea `MUST NOT` be accepted

### Misuse (InvalidFunc)

#### US-261129.170031-AC-Misuse-01: Reject Citation Theater and Era Mixing

- **FROM**
  - **Example:** `CEX-101`, `CEX-102`
  - **Rule:** `RULE-101`, `RULE-102`
- **GIVEN** a proposed Chapter 04 revision
- **WHEN** it adds citations without insight or classifies LLM/Agent-dependent methods as ClassicalSWE
- **THEN** review `MUST` reject the revision and retain the classical boundary
- **COUNTER** A recent publication explaining a classical method remains eligible when its method reasoning is LLM/Agent-independent

### Fault (InvalidFunc)

#### US-261129.170031-AC-Fault-01: Block Publication on Incomplete Evidence or Rendering Failure

- **FROM**
  - **Example:** `CEX-101`
  - **Rule:** `RULE-104`, `RULE-106`
- **GIVEN** a missing/unreadable required source, incomplete chapter claim trace, or PDF render failure
- **WHEN** the story attempts to finish publication
- **THEN** completion `MUST` stop, identify the missing evidence or rendering prerequisite, and preserve prior accepted artifacts
- **COUNTER** A finalized source/ledger set with successful PDF inspection may publish

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `RULE-101` | Review the complete relevant classical corpus. | Constraint | All sources materially used or explicitly excluded |
| `RULE-102` | Chapter 04 remains ClassicalSWE. | Constraint | Keep pre-2023, LLM/Agent-independent reasoning |
| `RULE-103` | Use thematic synthesis. | ActionEnabler | Consolidate ideas by argument, not source order |
| `RULE-104` | Trace every material claim. | Constraint | Maintain the source-to-claim ledger |
| `RULE-105` | Defer method/command changes. | Constraint | Record opportunities only |
| `RULE-106` | Translate and publish after English finalization. | Constraint | Chinese parity and fresh PDFs |

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Chapter 05 post-LLM/Agentic refresh | P0 Functional / Typical | Separate era and reference set; selected Candidate A split | Create sibling `US-catddMaintainer-refreshBeyondXyzSpecChapterFromRefDocs` | created |
| Harvest method/command refinements | P0 Functional / Typical | Must consume both refreshed chapters and the consolidated opportunity ledger | Create after both chapter stories complete | deferred |

**Split Decision:** Separate Chapter 04 and Chapter 05 stories; keep method/command changes as a downstream follow-up.

---

## Scope

### In scope

- `devBooks/Action/04_applyClassicSWE.md`
- `devBooks/ActionZH/04_applyClassicSWE.md`
- `devBooks/README_ReferenceInsightLedger.md` Chapter 04 rows
- `devBooks/CaTDD_in_Action.pdf` and `devBooks/CaTDD_in_Action_ZH.pdf`
- Chapter-04-specific tests and acceptance evidence

### Non-goals

- Modifying Chapter 05 except for temporary cross-chapter consistency review
- Editing `methodPrompts/` or `slashCommands/`
- Implementing the deferred method/command harvest
- Adding a fixed citation count
- Adding unfinished code-agent material

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` for source/ledger/structure/PDF checks; `UserTesting` for editorial synthesis |
| **Required `TestScope` & Environment** | `realSysRtm` local repository and PDF inspection |
| **Required CaTDD Categories** | P0 Typical, Edge, Misuse, Fault |
| **Required SPEC & Doc Surfaces** | English/Chinese Chapter 04, source-to-claim ledger, tests/readmes, fresh PDFs |
| **Not-Done Conditions** | Untraced claims, missing source disposition, shallow marker-only changes, era mixing, stale PDFs, or method/command edits |
| **Approved Deferrals** | Chapter 05 sibling story; method/command refinement harvest follow-up |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation |
| --- | --- | --- | --- |
| 1 | “Deep” could become subjective or citation-count driven. | High | Require thematic synthesis plus per-claim disposition rather than a quota. |
| 2 | The chapter may become encyclopedic. | Medium | Consolidate convergent sources and exclude incidental material with rationale. |
| 3 | Architecture books may encourage features outside CaTDD book scope. | Medium | Record method/command implications without implementing them in this story. |
| 4 | Chinese translation may lag English changes. | High | Translate only after English review and compare structural/technical parity. |

---

## Initial Acceptance Questions

| # | Question | Blocks Ready? | Status |
| --- | --- | --- | --- |
| 1 | Should Chapter 04 and 05 be split? | yes | answered: Candidate A |
| 2 | Per-source atlas or thematic synthesis? | yes | answered: thematic synthesis plus source-to-claim ledger |
| 3 | Should method/command refinements happen in this story? | yes | answered: no; capture as a future issue |

---

## Ambiguity Warnings

| # | Smell Code | Pattern | Resolution |
| --- | --- | --- | --- |
| 1 | `SMELL-BOUND` | “deep / insightful” | Operationalized through thematic synthesis and source-to-claim ledger |
| 2 | `SMELL-VAGUE` | “many updates” | Avoided quota; update wherever a material insight is relevant |

---

## Traceability

- Source issue: `.catdd/spec/analyzedNews/20261129-deep-refresh-action-chapters04-05-refdocs-Issue.md`
- Project story index: `README_UserStories.md`
- Related closed story: `.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md`
- Sibling story: `.catdd/spec/todoUS/20261129-deeply-refresh-beyondxyzspec-chapter05-UserStory.md`
- Future candidate: method/command refinement harvest after both chapter stories

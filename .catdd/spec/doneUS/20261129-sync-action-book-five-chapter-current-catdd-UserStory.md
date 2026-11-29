# Synchronize the Bilingual CaTDD in Action Book and Generate Fresh PDFs

> **Story ID:** US-catddMaintainer-syncBilingualActionBookAndPdfs | **State:** doing | **Priority:** P0
> **StoryIdAlias:** US-261129.110338
> **CreatedAt:** 2026-11-29T11:03:38+08:00
> **Source:** `.catdd/spec/analyzedNews/20261129-sync-action-books-five-chapter-current-catdd-Issue.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Active Work Status

- **Status:** DONE on 2026-11-29 through `/SPEC_closeUserStory`.
- **Execution mode:** `autonomousMode (active)` by explicit developer request on 2026-11-29.
- **Branch strategy:** pending developer decision; no branch was created or switched automatically.
- **Traceability:** Story ID, StoryIdAlias, CreatedAt, source archive, and all 10 CaTDD-AC identities are preserved from `todoUS/`.
- **Task plan:** `.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory-Tasks.md`.
- **Requirement review:** `PASS` with advisory severity; 10/10 story/ledger AC parity verified.
- **Detailed design:** `PASS` on the second review with advisory severity. Findings `DD-REV-01..04` are resolved; 10/10 ACs and 20 TP/TC design links are complete, with 20 TCs explicitly pending materialization.
- **Architecture verification:** `PASS (verification-only)` with advisory severity. [devBooks/README_ArchVerifyDesign.md](../../../devBooks/README_ArchVerifyDesign.md) owns the same-ID `UserTesting` promotion for `TP-017..020`; no architecture or runtime-topology change is claimed.
- **Product implementation:** renderer and bilingual five-chapter books are complete; both PDFs regenerate and verify against source digests.
- **Product review:** `PASS`; all 20 tests GREEN and the full-page visual review found no remaining clipping, missing CJK glyphs, or black-box artifacts.
- **Post-code test review:** `PASS`; all 20 tests remain GREEN with current trace rows and companion READMEs.
- **Pre-close commit:** `e07c802` contains the verified story span; mirror check passed.
- **Closure:** Story and paired tasks moved to `doneUS`; all 10 ACs are marked done.
- **Post-close commit:** Closure-generated lifecycle/meta changes are committed.
- **Merge:** Auto-skipped; no dedicated story branch was created.
- **Next lifecycle action:** None; story lifecycle complete.
- **Implementation status:** not started.

---

## Story Statement

**As a** CaTDD maintainer and book reader,
**I want** English chapters 01–03 driven by the latest `methodPrompts` and `slashCommands`, chapters 04–05 refreshed against relevant `refDocs`, an accurate and idiomatic Chinese translation of that finalized English source, and fresh PDFs generated directly from both finalized Markdown editions,
**So that** both language editions consistently describe current CaTDD without stale `asyncCodeAgent` material or outdated chapter structure.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | English source hierarchy, Chinese translation relationship, both PDFs, five-chapter structure, and exclusions are explicit |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Exact chapter order, source-to-PDF direction, chapter parity, and PDF render checks are observable |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | `EX-01..EX-06`, `CEX-01..CEX-03`, and all four P0 categories are defined |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Each AC cites the analyzed issue, latest method/command sources, selected `refDocs`, or the developer decision |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Authoritative source sets, local `markdown` + `reportlab`, translation quality, missing historical renderer, and stale PDFs are recorded |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | Source parity, PDF freshness, no partial output, and render inspections are explicit |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | Story ID, alias, AC IDs, source, and repository scope are registered |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | The developer selected a single end-to-end story and directed direct Markdown-to-PDF generation |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | One documentation product with two language sources and two derived artifacts; no separate renderer-recovery project |
| Ready decision | Stage 1 Sufficiency Gate | Ready | Scope, expected chapter model, exclusions, and verification are sufficient for `SPEC_openUserStory` |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 8 | Keeps the public-facing CaTDD book aligned with the current method. |
| User Value | 8 | Readers get consistent, current English and Chinese editions. |
| Cost / Effort | 5 | Five chapters require review and translation synchronization, followed by two PDF renders. |
| Risk / Complexity | 4 | Markdown parity and PDF rendering must be checked carefully, especially Chinese glyph coverage and pagination. |

**Priority Score:** (8 + 8) / (5 + 4) = **1.78** | **Priority:** P0

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-syncBilingualActionBookAndPdfs` | Align both language editions to five chapters and regenerate both PDFs | Analyzed issue `20261129-sync-action-books-five-chapter-current-catdd-Issue.md` |
| Blue Rule | `RULE-01` | English chapter 01 MUST source conceptual CaTDD meaning from the latest `methodPrompts`; chapters 02–03 MUST source workflow and command descriptions from the latest `methodPrompts` and `slashCommands` respectively. | `AC-Typical-01` |
| Blue Rule | `RULE-02` | Chapter 04 represents ClassicalSWE concepts and methods established before 2023 whose reasoning does not depend on LLM or Agent concepts/methods; it SHOULD refresh against the complete relevant classical PDF collection under `refDocs/pdfs/`. | `AC-Typical-05` |
| Blue Rule | `RULE-03` | `devBooks/ActionZH` MUST be translated from the finalized English source in accurate, idiomatic Chinese; it MUST NOT perform an independent research or wording pass against `methodPrompts`, `slashCommands`, or `refDocs`. | `AC-Typical-02`, `AC-Edge-01` |
| Blue Rule | `RULE-04` | Each PDF MUST be generated directly from its finalized Markdown source: `Action` -> `CaTDD_in_Action.pdf`, `ActionZH` -> `CaTDD_in_Action_ZH.pdf`. | `AC-Typical-03` |
| Blue Rule | `RULE-05` | English and Chinese editions MUST preserve chapter order, heading structure, links, code examples, identifiers, and semantic coverage while allowing natural-language prose to differ. | `AC-Typical-04`, `AC-Edge-01` |
| Blue Rule | `RULE-06` | `asyncCodeAgent` and unfinished `specCodeAgentCLI` material MUST NOT appear in active Markdown or PDF content until that implementation is complete. | `AC-Misuse-01` |
| Blue Rule | `RULE-07` | PDFs MUST NOT be treated as source or regenerated before both Markdown sets are finalized and validated. | `AC-Misuse-02` |
| Blue Rule | `RULE-08` | If direct Markdown-to-PDF rendering is unavailable or fails, generation MUST stop without replacing accepted PDFs with partial/corrupt output and MUST report the failed prerequisite. | `AC-Fault-01` |
| Blue Rule | `RULE-09` | Chapter mismatch, continuation errors, missing required files, or stale `asyncCodeAgent` content MUST block PDF replacement. | `AC-Fault-02` |
| Blue Rule | `RULE-10` | Chapter 05 represents the post-LLM/agent-era landscape, including Spec-Driven Development and AI-native/agentic software engineering; it SHOULD refresh against current LLM/agent `refDocs` and compare them honestly with CaTDD. | `AC-Typical-05` |
| Green Example | `EX-01` | Chapters 01–03 are refreshed against current `CaTDD_methodPrompt.md`, workflow/test-structure prompts, `Px-SpecFlow.md`, and the current command catalog/flows. | `AC-Typical-01` |
| Green Example | `EX-02` | The Chinese book removes `04_asyncCodeAgent.md`, renames the next chapters to `04_applyClassicSWE.md` and `05_beyondXyzSpec.md`, and accurately translates the finalized English using idiomatic Chinese. | `AC-Typical-02`, `AC-Edge-01` |
| Green Example | `EX-03` | The maintainer runs a local Markdown-to-PDF render using available Python `markdown` and `reportlab` support and writes both PDFs from the finalized sources. | `AC-Typical-03` |
| Green Example | `EX-04` | The rendered PDFs show five chapters, aligned section structure, readable code blocks, working links, and readable Chinese text without missing glyphs. | `AC-Typical-03`, `AC-Typical-04` |
| Green Example | `EX-05` | Chapter 04 is checked against the classical corpus: TDD/agile testing, BDD/specification by example, DDD, architecture, C4 visualization, and living documentation, without treating LLM/agent material as part of ClassicalSWE. | `AC-Typical-05` |
| Green Example | `EX-06` | Chapter 05 is checked against LLM/agent-era and Spec-Driven Development records, including agentic SWE surveys, AI-native specification work, EPIC, PRD synthesis/benchmarks, and CaTDD comparisons. | `AC-Typical-05` |
| Green Counter-Example | `CEX-01` | A PDF still contains the old six-chapter table of contents or `asyncCodeAgent`. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-02` | One language contains five chapters while the other contains six, or chapter continuation numbering remains based on the six-chapter model. | `AC-Typical-02`, `AC-Fault-02` |
| Green Counter-Example | `CEX-03` | Rendering fails after producing a truncated PDF and the stale accepted PDF is replaced with that partial file. | `AC-Fault-01` |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
    A["Current English Markdown"] --> B["Update and validate five English chapters"]
    B --> C{"English chapter structure valid?"}
    C -- "No" --> C1["Correct English source; do not render PDF"]
    C -- "Yes" --> D["Synchronize five Chinese chapters from English"]
    D --> E{"Chinese structure and semantics aligned?"}
    E -- "No" --> E1["Correct Chinese source; do not render PDF"]
    E -- "Yes" --> F["Render CaTDD_in_Action.pdf"]
    F --> G["Render CaTDD_in_Action_ZH.pdf"]
    G --> H["Inspect chapters, links, code blocks, pagination, and glyphs"]
    H --> I{"Both PDFs valid?"}
    I -- "No" --> I1["Preserve prior accepted PDFs and report failure"]
    I -- "Yes" --> J["Publish finalized Markdown and PDFs"]
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | The historical custom renderer is absent. | Resolved by developer decision: generate directly from Markdown using an available local rendering path; no renderer-recovery story is required. |
| 2 | Translation wording can naturally differ. | Resolved as a non-goal: semantic chapter/section coverage and technical meaning align; sentence-level wording need not be identical. |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| English chapters | input/output | Five Markdown files | yes | Exact five-chapter order | Maintainer | Chinese sync and English PDF | Chapter and heading audit |
| Latest method/command sources | input | Markdown files under `methodPrompts/` and `slashCommands/` | yes for chapters 01–03 | Current checked-in source at update time | Method and command owners | English chapters 01–03 | Direct source trace and stale-term review |
| Curated reference records | input | Markdown and PDF/EPUB sources under `refDocs/` | should for chapters 04–05 | Current relevant records; no invented citations | Reference owner | English chapters 04–05 | Claim-to-reference review |
| Chinese chapters | output | Five Markdown files | yes | Accurate idiomatic Chinese translation of final English | Maintainer | Chinese PDF | Structural and semantic parity |
| Markdown renderer | tool | Local Python `markdown` + `reportlab` or equivalent installed local path | yes | No network requirement | Maintainer | PDFs | Render trial |
| English PDF | output | PDF binary | yes | Generated from final English Markdown | Renderer | Maintainer/reader | Text extraction and visual inspection |
| Chinese PDF | output | PDF binary | yes | Generated from final Chinese Markdown | Renderer | Maintainer/reader | Text extraction, visual inspection, glyph check |

## Source Authority

| Chapter | Authority | Required / Recommended Source Set |
| --- | --- | --- |
| `01_defineConcepts` | Latest method semantics | `methodPrompts/README.md`, `methodPrompts/CaTDD_methodPrompt.md`, `CaTDD_methodPrompt-testStructure.md`, and relevant test-point/design prompts |
| `02_chatVibeCoding` | Latest method and flow semantics | Current `methodPrompts/` guidance plus `slashCommands/flows/Px-SpecFlow.md` and command-mode guidance |
| `03_callSlashCommands` | Latest command contracts | `slashCommands/README_UserGuide.md`, `SPEC_slashCommandTemplate.md`, `flows/Px-SpecFlow.md`, P0/P1/P2 flows, and the current command catalog |
| `04_applyClassicSWE` | ClassicalSWE foundations | SHOULD review concepts/methods established before 2023 that do not depend on LLM or Agent concepts/methods, using all relevant classical PDFs under `refDocs/pdfs/` plus the architecture comparison record |
| `05_beyondXyzSpec` | Post-LLM/agentic landscape | SHOULD review Spec-Driven Development, AI-native engineering, Agentic SWE, PRD benchmark/synthesis, and CaTDD comparison records under `refDocs/blogs/`, `refDocs/papers/`, and `refDocs/epubs/` |

The source sets are evaluated from the repository state at update time. Chapter
04–05 reference review is recommended (`SHOULD`), but unsupported claims and
invented citations remain forbidden.

Recommended chapter 04 reference records:

- `refDocs/pdfs/Test Driven Development for Embedded C.pdf`
- `refDocs/pdfs/AgileTesting.pdf`
- `refDocs/pdfs/BDD-in-Action.pdf`
- `refDocs/pdfs/Specification by Example.pdf`
- `refDocs/pdfs/ImplementingDomain-Driven-Design.pdf`
- `refDocs/pdfs/LearningDomain-DrivenDesign.pdf`
- `refDocs/pdfs/DesigningSoftwareArchitectures.pdf`
- `refDocs/pdfs/Documenting Software Architectures.pdf`
- `refDocs/pdfs/Model-Based System Architecture.pdf`
- `refDocs/pdfs/Software Architecture in Practice.pdf`
- `refDocs/pdfs/Software systems architecture.pdf`
- `refDocs/pdfs/The C4 Model-Visualizing Software Architecture.pdf`
- `refDocs/pdfs/ Living Documentation.pdf`
- `refDocs/pdfs/The_Living_Spec.pdf`
- `refDocs/books/Fundamentals-of-Software-Architecture-2e_vs_CaTDD.md`

Recommended chapter 05 reference records:

- `refDocs/epubs/AI Agents in Action E2.epub`
- `refDocs/epubs/Building LLM Applications with DSPy.epub`
- `refDocs/blogs/03_martin_fowler_tdd_inside_the_agent_loop.md`
- `refDocs/blogs/06_simon_willison_ai_assisted_development_needs_automated_tests.md`
- `refDocs/blogs/07_simon_willison_coding_agents_python_tests.md`
- `refDocs/blogs/13_martin_fowler_understanding_spec_driven_development.md`
- `refDocs/blogs/14_marmelab_spec_driven_development_waterfall_strikes_back.md`
- `refDocs/papers/2312.04687_LLM4TDD_Best_Practices_for_TDD_Using_Large_Language_Models.pdf`
- `refDocs/papers/2402.13521_Test_Driven_Development_for_Code_Generation.pdf`
- `refDocs/papers/2408.02479_From_LLMs_to_LLM_based_Agents_for_Software_Engineering_Survey.pdf`
- `refDocs/papers/2409.02977_Large_Language_Model_Based_Agents_for_Software_Engineering_Survey.pdf`
- `refDocs/papers/2505.05283_SDLC_Perspective_Survey_of_Benchmarks_for_Code_LLMs_and_Agents.pdf`
- `refDocs/papers/2607.16680_vs_CaTDD.md`
- `refDocs/papers/2610.07534_vs_CaTDD.md`
- `refDocs/papers/PRD_with_LLM_vs_CaTDD.md`
- `refDocs/papers/2510.24358v3_PRDBench_vs_CaTDD.md`
- `refDocs/papers/2609.38269v3_Zero2Repo_Can_Coding_Agents_Build_Repositories_from_Scratch.pdf`
- `refDocs/papers/2604.23509v3_SeGa_vs_CaTDD.md`
- `refDocs/papers/2611.15920v1_Spec_Driven_PBT_Deriving_Semantic_Invariants_from_Code_Specifications.pdf`

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261129.110338-AC-Typical-01: Source English Chapters 01–03 From Latest Method and Command Contracts

- **FROM**
  - **Example:** `EX-01`
  - **Rule:** `RULE-01`
- **GIVEN**
  - The current `devBooks/Action` source set and current CaTDD method sources
- **WHEN**
  - The maintainer updates the English book
- **THEN**
  - `devBooks/Action` `MUST` contain exactly these chapters in order: `01_defineConcepts`, `02_chatVibeCoding`, `03_callSlashCommands`, `04_applyClassicSWE`, and `05_beyondXyzSpec`.
  - Chapter 01 `MUST` source current CaTDD concepts from `methodPrompts/`.
  - Chapter 02 `MUST` source current VibeCoding/SpecCoding distinctions from the latest `methodPrompts/` and `slashCommands/`.
  - Chapter 03 `MUST` source current command families, lifecycle, artifacts, modes, and command contracts from the latest `slashCommands/`.
  - The content `MUST NOT` preserve stale command names or unfinished `asyncCodeAgent`/`specCodeAgentCLI` material as current.
- **COUNTER**
  - Six chapters, a missing chapter, duplicate numbering, or stale current-method claims `MUST NOT` be accepted.

**Open Questions:** None

#### US-261129.110338-AC-Typical-02: Synchronize the Chinese Book and Renumber It

- **FROM**
  - **Example:** `EX-02`
  - **Rule:** `RULE-03`, `RULE-05`
- **GIVEN**
  - Finalized English Markdown and the current six-file Chinese source set
- **WHEN**
  - The maintainer synchronizes `devBooks/ActionZH`
- **THEN**
  - The active Chinese book `MUST` contain exactly the same five chapter filenames, order, and numbering as the English source.
  - `devBooks/ActionZH/04_asyncCodeAgent.md` `MUST` be removed from the active book and preserved only through Git history.
  - The remaining Chinese chapters `MUST` be renumbered so `applyClassicSWE` is chapter 04 and `beyondXyzSpec` is chapter 05.
  - The Chinese content `MUST` be translated from the finalized English source in accurate, idiomatic Chinese and `MUST NOT` perform an independent research pass against `methodPrompts`, `slashCommands`, or `refDocs`.
- **COUNTER**
  - Keeping six Chinese chapters, retaining async content, or leaving non-contiguous chapter numbers `MUST NOT` be accepted.

**Open Questions:** None

#### US-261129.110338-AC-Typical-03: Render Fresh PDFs Directly From Finalized Markdown

- **FROM**
  - **Example:** `EX-03`, `EX-04`
  - **Rule:** `RULE-04`
- **GIVEN**
  - Both Markdown sets pass chapter and semantic alignment checks
- **WHEN**
  - The maintainer generates the PDFs
- **THEN**
  - `CaTDD_in_Action.pdf` `MUST` be generated from `devBooks/Action`, and `CaTDD_in_Action_ZH.pdf` `MUST` be generated from `devBooks/ActionZH`.
  - Both PDFs `MUST` expose searchable text, five chapters in matching order, readable links and code blocks, usable pagination, and readable Chinese text without missing glyphs.
- **COUNTER**
  - Using a PDF as the source for the other edition, copying old PDF content, or accepting a visually truncated render `MUST NOT` occur.

**Open Questions:** None

#### US-261129.110338-AC-Typical-04: Preserve Bilingual Structure and Semantic Coverage

- **FROM**
  - **Example:** `EX-02`, `EX-04`
  - **Rule:** `RULE-05`
- **GIVEN**
  - Final English and Chinese Markdown chapter sets
- **WHEN**
  - The maintainer compares the editions
- **THEN**
  - Chapter order, heading hierarchy, links, code examples, and required semantic coverage `MUST` align wherever the content is a direct translation.
  - Natural-language examples MAY differ in wording and locale-specific explanation while preserving the same technical meaning.
- **COUNTER**
  - Dropping a section, changing chapter order, or allowing a technical instruction to diverge `MUST NOT` occur.

**Open Questions:** None

#### US-261129.110338-AC-Typical-05: Refresh Chapters 04–05 Against Relevant Reference Records

- **FROM**
  - **Example:** `EX-05`, `EX-06`
  - **Rule:** `RULE-02`, `RULE-10`
- **GIVEN**
  - Final English chapters 04–05 and the current `refDocs/` collection
- **WHEN**
  - The maintainer refreshes the conceptual foundations and Spec-Driven Development comparisons
- **THEN**
  - Chapter 04 `ClassicSWE` `MUST` represent concepts and methods established before 2023 whose reasoning does not depend on LLM or Agent concepts or methods.
  - Chapter 04 SHOULD verify those claims against the complete relevant classical PDF collection under `refDocs/pdfs/`, covering TDD, agile testing, BDD, specification by example, DDD, software architecture, architecture visualization, and living documentation.
  - Chapter 05 `beyondXyzSpec` `MUST` represent the post-LLM/agent-era landscape, including Spec-Driven Development, AI-native engineering, and Agentic SWE, and compare that landscape with current CaTDD.
  - Chapter 05 SHOULD verify Spec Kit, OpenSpec, AI-native/agentic SE, PRD, invariant, and CaTDD comparison claims against relevant `refDocs/blogs/`, `refDocs/papers/`, and `refDocs/epubs/` records.
  - If a claim has no supporting reference record, it `MUST` be retained only when it remains backed by current CaTDD source semantics or removed; unsupported citations `MUST NOT` be invented.
- **COUNTER**
  - Treating an LLM/Agent-dependent concept or method as ClassicalSWE, omitting a relevant classical PDF without a recorded exclusion, copying reference conclusions without adapting them to current CaTDD, or introducing an unresolvable citation `MUST NOT` be accepted.

**Open Questions:** None

### Edge (ValidFunc)

#### US-261129.110338-AC-Edge-01: Allow Natural Translation Adaptation Without Structural Drift

- **FROM**
  - **Example:** `EX-02`
  - **Rule:** `RULE-03`, `RULE-05`
- **GIVEN**
  - A Chinese translation where prose or examples need idiomatic adaptation
- **WHEN**
  - The maintainer translates the final English source
- **THEN**
  - The Chinese translation MAY adapt sentence structure for fluency, but it `MUST` remain accurate and idiomatic while preserving chapter names, order, section coverage, command names, identifiers, and technical conclusions.
- **COUNTER**
  - Word-for-word translation that is unreadable or structural divergence introduced for fluency `MUST NOT` be accepted.

**Open Questions:** None

### Misuse (InvalidFunc)

#### US-261129.110338-AC-Misuse-01: Reject Premature Async or Unfinished CLI Content

- **FROM**
  - **Example:** `CEX-01`
  - **Rule:** `RULE-06`
- **GIVEN**
  - A source or generated PDF edit that reintroduces `asyncCodeAgent` or unfinished `specCodeAgentCLI` material
- **WHEN**
  - The book update is prepared or rendered
- **THEN**
  - The change `MUST` be rejected from the active five-chapter edition; the removed material remains available only in Git history.
- **COUNTER**
  - Mature code-agent documentation that the developer explicitly authorizes after `specCodeAgentCLI` completion MAY be introduced later as a separately reviewed update.

**Open Questions:** None

#### US-261129.110338-AC-Misuse-02: Reject Stale-PDF and PDF-as-Source Workflows

- **FROM**
  - **Example:** `CEX-01`
  - **Rule:** `RULE-04`, `RULE-07`
- **GIVEN**
  - Existing six-chapter PDFs and unfinished Markdown synchronization
- **WHEN**
  - A contributor attempts to publish the old PDFs or derive Markdown from them
- **THEN**
  - The workflow `MUST` reject the PDFs as stale derived artifacts and require final Markdown-to-PDF regeneration.
- **COUNTER**
  - A PDF generated from the final validated Markdown `MUST` be accepted as the derived publication artifact.

**Open Questions:** None

### Fault (InvalidFunc)

#### US-261129.110338-AC-Fault-01: Preserve Accepted PDFs When Rendering Fails

- **FROM**
  - **Example:** `CEX-03`
  - **Rule:** `RULE-08`
- **GIVEN**
  - Final Markdown exists but the local rendering path is unavailable or generation fails
- **WHEN**
  - PDF generation is attempted
- **THEN**
  - The workflow `MUST` leave the prior accepted PDF untouched, remove or quarantine partial output, and report the failed renderer prerequisite.
- **COUNTER**
  - Successful rendering of both files `MUST` atomically replace the prior accepted PDFs only after validation.

**Open Questions:** None

#### US-261129.110338-AC-Fault-02: Block PDF Replacement on Source Structure Failure

- **FROM**
  - **Example:** `CEX-02`
  - **Rule:** `RULE-09`
- **GIVEN**
  - English/Chinese chapter counts differ, required chapter files are missing, numbering is non-contiguous, or async content remains active
- **WHEN**
  - Pre-render validation runs
- **THEN**
  - PDF generation `MUST NOT` proceed and the source defect `MUST` identify the offending chapter or parity mismatch.
- **COUNTER**
  - Matching five-chapter sources with valid required content MAY proceed to rendering.

**Open Questions:** None

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `BR-01` | English `Action` is the canonical content source for this update. | Constraint | Synchronize Chinese from finalized English |
| `BR-02` | Chapters 01–03 MUST source current semantics from `methodPrompts/` and/or `slashCommands/` as applicable. | Constraint | Refresh technical source material before translation |
| `BR-03` | Chapter 04 SHOULD be checked against all relevant classical PDFs in `refDocs/pdfs/`, covering TDD, agile testing, BDD, specification by example, DDD, architecture, visualization, and living documentation. | ActionEnabler | Ground ClassicalSWE foundations in a complete classical reference set |
| `BR-04` | The active book has exactly five chapters. | Constraint | Enforce chapter filenames, order, and numbering |
| `BR-05` | `asyncCodeAgent` remains removed until `specCodeAgentCLI` completion. | Constraint | Reject the stale chapter and unfinished CLI material |
| `BR-06` | PDFs are derived from finalized Markdown. | Fact | Render after source validation |
| `BR-07` | Chinese is a translation of final English in accurate, idiomatic Chinese. | ActionEnabler | Permit natural Chinese wording with structural and semantic parity checks |
| `BR-08` | Chapter 05 SHOULD be checked against post-LLM Spec-Driven Development, AI-native, and Agentic SWE references. | ActionEnabler | Ground the modern landscape in current research and agent-era evidence |
| `BR-09` | ClassicalSWE concepts and methods were established before 2023 and do not depend on LLM or Agent concepts/methods; a later explanation MAY be used only when it remains about that classical method. | Fact | Classify chapter 04 material by method era and LLM/Agent independence |

**Business Rule Decision:** All rules are explicit in the analyzed issue and developer clarification.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Reintroduce `asyncCodeAgent` after `specCodeAgentCLI` completion | P0 Functional / Typical | The required implementation and accepted book content do not exist yet | Create a new story after `specCodeAgentCLI` is complete | deferred |
| Recover the historical custom renderer | P3 Addons / Tooling | Developer directed direct PDF generation from Markdown; renderer recovery is unnecessary | Use an available local Markdown-to-PDF path | rejected |

**Split Decision:** Keep as one story. The Markdown updates and PDF generation form one publication workflow, with Markdown as the required upstream input.

---

## Scope

### In scope

- `devBooks/Action/*.md`
- `devBooks/ActionZH/*.md`
- `devBooks/CaTDD_in_Action.pdf`
- `devBooks/CaTDD_in_Action_ZH.pdf`
- Renderer or verification tooling required only to generate and inspect those PDFs

### Non-goals

- Adding `asyncCodeAgent` or `specCodeAgentCLI` documentation before completion
- Reconstructing the historical custom renderer
- Changing CaTDD method or slash-command semantics
- Adding chapters beyond the confirmed five
- Modifying `.gitignore`, `introWeb/`, or `playKata/`
- Treating PDF as source or publishing incomplete/truncated PDFs

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` source-structure checks plus `UserTesting` rendered-PDF inspection |
| **Required `TestScope` & Environment** | `realSysRtm` local POSIX/Python environment with installed `markdown` and `reportlab` |
| **Required CaTDD Categories** | P0 Typical, Edge, Misuse, and Fault |
| **Required SPEC & Doc Surfaces** | English and Chinese five-chapter Markdown sets; both regenerated PDFs; renderer/verification instructions used for reproduction |
| **Not-Done Conditions (`MUST NOT close if`)** | Chapter parity fails; chapters 01–03 are not sourced from current method/command contracts; chapter 04 mixes LLM/agent-era material into Classical SWE or chapter 05 fails to cover the post-LLM/agentic landscape; `asyncCodeAgent` or unfinished `specCodeAgentCLI` content remains active; a PDF predates final Markdown; any PDF is partial, unreadable, lacks searchable text, or has missing Chinese glyphs; unrelated files are modified |
| **Approved Deferrals** | New code-agent chapter until `specCodeAgentCLI` is complete; historical renderer recovery |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | English Markdown may still contain stale CaTDD terminology. | Medium | Review against current method and SpecFlow sources during content update. |
| 2 | Chapter 04 may absorb LLM/agent-era material that belongs in chapter 05. | Medium | Use all relevant classical PDFs under `refDocs/pdfs/`; keep LLM/agent-dependent concepts and methods in chapter 05. |
| 3 | Chapter 05 may omit current AI-native/Agentic SWE or unreleased code-agent details. | Medium | Use agent-era and Spec-Driven Development references; exclude unfinished `specCodeAgentCLI` architecture. |
| 4 | Chapters 04–05 may cite conclusions not traceable to current `refDocs/`. | Medium | Review against the Source Authority table and remove or qualify unsupported claims. |
| 5 | Chinese translation may be literal or structurally divergent. | Medium | Require accurate, idiomatic Chinese plus chapter, heading, command/identifier, and section parity. |
| 6 | `reportlab` PDF generation can mishandle Chinese fonts or Markdown structures. | High | Trial-render Chinese text first; use an installed CJK-capable font and verify visually. |
| 7 | Existing PDFs are stale and contain six-chapter structure. | High | Never publish them unchanged; replace only after both Markdown sets pass. |
| 8 | PDF generation can leave partial files on failure. | Medium | Render to temporary files and atomically replace accepted outputs after validation. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Should PDFs be generated with the historical custom renderer or any available Markdown-to-PDF path? | Missing renderer | no | Answered by developer: directly generate PDFs from Markdown | answered |
| 2 | Must translations match sentence-for-sentence? | Translation review | no | Resolved as semantic and structural parity, with natural-language adaptation allowed | answered |
| 3 | Is “ClassicSWE” a strict pre-2023 cutoff? | Chapter boundary review | no | Resolved: ClassicalSWE means concepts/methods established before 2023 and not dependent on LLM/Agent concepts/methods; later explanatory works may be used only for those same classical methods | answered |
| 4 | Does `beyondXyzSpec` include AI-native and Agentic SWE? | Chapter boundary review | no | Resolved: chapter 05 covers the post-LLM/agent-era landscape and its implications for Spec-Driven Development | answered |

**Gate:** No blocking acceptance question remains. This story is READY for `SPEC_openUserStory`.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-VAGUE` | “update the book” could imply rewriting every explanation | Scope | None blocking: the story requires current-method alignment across the confirmed five chapters, not a ground-up rewrite or new chapter. |
| 2 | `SMELL-BOUND` | “readable Chinese text” needs an observable render check | Story Completion Conditions | None blocking: verify extraction, visible glyph coverage, and manual page inspection. |

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw issue and Chat History | `.catdd/spec/analyzedNews/20261129-sync-action-books-five-chapter-current-catdd-Issue.md` |
| Project story index | `README_UserStories.md` |
| English Markdown set | `devBooks/Action/01_defineConcepts.md` through `05_beyondXyzSpec.md` |
| English chapters 01–03 source set | Latest `methodPrompts/` and `slashCommands/` files named in `## Source Authority` |
| English chapters 04–05 reference set | Relevant `refDocs/blogs/` and `refDocs/papers/` records named in `## Source Authority` |
| Chinese Markdown set | `devBooks/ActionZH/01_defineConcepts.md` through `05_beyondXyzSpec.md` after synchronization |
| English PDF | `devBooks/CaTDD_in_Action.pdf` |
| Chinese PDF | `devBooks/CaTDD_in_Action_ZH.pdf` |
| This story ID | `US-catddMaintainer-syncBilingualActionBookAndPdfs` (`US-261129.110338`) |

---

## Abort Evidence

Not applicable; this story analyzes a new pending issue rather than correcting an aborted UserStory.

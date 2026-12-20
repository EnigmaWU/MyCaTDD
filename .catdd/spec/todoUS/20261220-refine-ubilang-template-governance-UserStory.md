# Refine README_UbiLangTemplate.md into a Full Terminology-Governance Contract

> **Story ID:** US-catddMaintainer-refineUbiLangTemplateGovernance | **State:** todo | **Priority:** P1
> **StoryIdAlias:** US-261220.212534
> **CreatedAt:** 2026-12-20T21:25:34+08:00
> **Source:** `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md`
> **CaTDD Class:** P0 Functional
> **Primary Category:** Typical

---

## Story Statement

**As a** CaTDD maintainer,
**I want** `slashCommands/templates/README_UbiLangTemplate.md` to become a full terminology-governance contract grounded in DDD, requirements engineering, ISO/IEC/IEEE 29148, and EPIC evidence—with stable term identities and lifecycle, bounded-context ownership and translation, approved-definition provenance, acronyms, canonical examples and semantic links, explicit normative-keyword mapping, bilingual identity parity, and machine-checkable fitness rules,
**So that** project architecture authors, reviewers, and CodeAgents can create a precise, context-scoped, traceable `README_UbiLang.md` without synonym drift, ambiguous obligations, invented approvals, or duplicated glossary tables in `projectContext.md`.

---

## Story Readiness Snapshot

| Lens | EPIC Dimension | Answer | Evidence |
| --- | --- | --- | --- |
| User value & behavioral scope are explicit | `C1 Scope Discipline` | yes | Developer selected Candidate B (full terminology governance) for issue B; scope is the canonical template plus its template-contract tests. Issue A, existing project instances, commands, and installer refresh are explicitly out of scope. |
| Observable & measurable outcome exists | `E1 Unambiguous` + `E3 Verifiable` | yes | Required headings, table columns, controlled enums, `TF-01..TF-12` fitness rules, placeholder syntax, ISO/Volere mapping, usage example, and deterministic assertions in `scripts/test_readme_templates.sh`. |
| Concrete examples & exceptional paths exist | `E2 Singular` + `P2 Complete` | yes | `EX-01..EX-09` and `CEX-01..CEX-09` cover term registration, lifecycle, context translation, acronyms, ambiguity decisions, localization, normative mapping, small projects, tests, invalid governance drafts, and fault handling. |
| Every AC has source-backed evidence | `E3 Verifiable` + `I2 Consistent` | yes | Each AC traces to `EX-*/CEX-*` and `RULE-*` supported by the analyzed issue, DDD/Volere/ISO/EPIC references, current template, and repository tests. |
| Dependencies, assumptions & risks are declared | `P1 Dependency Control` | yes | Compatibility with `scripts/test_readme_templates.sh`, `scripts/test_metaspec_workspace.sh`, existing `SPEC = youWantR + iWhyD + aiHowC` formula, and `Core System Concept Model` is explicit; B precedes A and existing-document migration. |
| Story-specific completion conditions are stated | `E3.4 Completion & Readiness` | yes | Defined in `## Story Completion Conditions (EPIC E3.4)` below. |
| Template structure & stable IDs are preserved | `I1 Conforming` | yes | `US-catddMaintainer-refineUbiLangTemplateGovernance` / `US-261220.212534` (created `2026-12-20T21:25:34+08:00`) is registered in `README_UserStories.md`; all 9 P0 ACs use category-qualified IDs. |
| Blocking questions remain | `E1.1 Clarification-Seeking` | no | Developer selected Candidate B; the remaining scope questions (runtime validator, existing project instance migration, USER vocabulary, localized template file) are resolved as explicit non-goals/follow-ups. |
| Story size is acceptable | `E2 Singular` + `C1 Scope Discipline` | yes | All changes concern one coherent template schema and its contract tests; follow-ups are explicitly separated. |
| Ready decision | Stage 1 Sufficiency Gate | Ready | Complete, bounded, source-backed, with no open blocking questions and deterministic contract verification. |

---

## Priority

| Dimension | Score (1-9) | Rationale |
| --- | --- | --- |
| Business Value | 8 | Establishes the project-level semantic contract that prevents terminology drift across requirements, architecture, detailed design, tests, and code. |
| User Value | 8 | Gives project authors, reviewers, and CodeAgents a practical structure for defining and evolving unambiguous domain language. |
| Cost / Effort | 6 | Requires a substantive template redesign plus deterministic contract assertions while preserving existing CaTDD sections and tests. |
| Risk / Complexity | 5 | The template becomes larger and wider; compatibility, placeholder discipline, and deterministic-vs-semantic validation need careful handling. |

**Priority Score:** (8 + 8) / (6 + 5) = **1.45** | **Priority:** P1

---

## Mode Decision

| Decision | Value | Rationale |
| --- | --- | --- |
| `analysis_mode` | `BRAINSTORM` | Default mode applied. The issue contained a material scope choice among four candidate story shapes. |
| `analysis_depth` | `detailed` | The issue spans strategic DDD, requirements terminology, normative language, localization, evidence provenance, and template validation. |
| `execution_mode` | `manualMode` | Executed interactively with the developer in the current SpecCoding session. |
| Clarification outcome | Resolved | Developer explicitly selected **Candidate B — Full terminology governance**. Scope is one template-governance story; issue A, existing project instances, localized template files, and a standalone runtime validator are deferred. |
| Story-shape decision | One atomic story (Candidate B) | All added sections and rules form one schema for `README_UbiLangTemplate.md` and one contract test surface. Splitting the schema would create temporary structural churn and delay issue A. |

---

## Issue Analysis & Insights

### Evidence Inventory

| Source | Facts Found | Confidence | Gap |
| --- | --- | --- | --- |
| `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md` | Captures the developer request, B-before-A sequencing, candidate refinement dimensions, and explicit open scope questions. | high | Initial Candidate A-D choice resolved by developer selecting Candidate B. |
| `slashCommands/templates/README_UbiLangTemplate.md` | Current 97-line template has controlled modal vocabulary, a Core System Concept Model, a small six-column term table, enumerated states/value sets, three Sync & Review bullets, and a Usage Example. It lacks term IDs, lifecycle/status, localized labels, context translation, acronyms, decision provenance, canonical examples, and fitness rules. | high | None. |
| `refDocs/pdfs/LearningDomain-Driven-Design.pdf` and `refDocs/pdfs/ImplementingDomain-Driven-Design.pdf` | Ubiquitous Language is context-scoped: one term has one meaning in a Bounded Context, synonyms are prohibited, business language replaces technical jargon, and Context Maps govern translation across contexts. | high | Applied as design principles, not copied prose. |
| `refDocs/epubs/Mastering the Requirements Process_ Getting Requirements Right.epub` and `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md` | Volere Section 4a calls for a glossary of agreed terms and acronyms; Section 7 adds a data dictionary; Chapter 17 requires consistent terminology and warns that `should` signals optionality; `shall`/`should` discipline aligns with `SMELL-MODAL`. | high | CaTDD uses RFC-style uppercase tokens; the divergence must be documented rather than silently resolved. |
| `refDocs/iso/ISO IEC IEEE 29148-2018.pdf` | Requires well-formed requirements, formal and consistently applied terms, active voice, and controlled modal wording (`shall`, `should`, `may`); notes `must` can be ambiguous and discourages negative requirements. | high | CaTDD intentionally uses uppercase `MUST`/`MUST NOT`; mapping and divergence must be explicit. |
| `refDocs/papers/2610.07534_vs_CaTDD.md` | EPIC `E1.3` bounded vocabulary, `E1.4` normative consistency, `I1.2` stable identifiers, `I2.1` standardized definitions, `I2.3` cross-artifact traceability, zero duplication in `projectContext.md`, and terminology fitness functions. | high | Some EPIC checks are review-level rather than purely machine-checkable. |
| Supporting references: `2604.23509v3_SeGa_vs_CaTDD.md`, `2610.35488v2_FeatureLoop_vs_CaTDD.md`, `2610.29996v1_HiddenLens...md`, `2602.04210v2_InteractivePRD_vs_CaTDD.md`, `Specification by Example.pdf`, `DocumentingSoftwareArchitectures.pdf` | Support links to cross-story invariants/states/contracts, evolving-term history, ambiguity-decision provenance, canonical executable examples, glossary/acronym ownership, and architectural cross-links. | medium | Used selectively to justify Candidate-B governance fields; not a mandate to copy every concept. |
| `scripts/test_readme_templates.sh`, `scripts/test_metaspec_workspace.sh`, `.gitignore` | Tests currently require the template to exist, contain `Usage Example`, `## 2. Core System Concept Model`, and `SPEC = youWantR + iWhyD + aiHowC`. The canonical tracked file is `slashCommands/templates/README_UbiLangTemplate.md`; `.catdd/slashCommands/` is ignored. | high | Existing assertions must remain GREEN and new governance assertions must be added. |

### Observed vs Expected Delta

| Area | Observed | Expected |
| --- | --- | --- |
| Term identity and lifecycle | Free-form `Canonical Term` row with no stable ID, status, revision history, or replacement trace. | Stable `Term ID` (`UBI-<nnn>`), canonical/localized labels, lifecycle status, revision history, and replacement/reason for deprecated or retired terms. |
| Context ownership and translation | One `Bounded Context / Scope` column; no rule or table for same-label terms in different contexts. | Context-scoped meaning plus a Cross-Context Term Translation table with context mapping patterns, meaning differences, translation rules, and owners. |
| Definition provenance | `Source / Owner` treats provenance and accountability as one free-form cell. | Explicit `Source / Decision` and `Owner / Approver`, supporting Definition & Ambiguity Decision Log entries with evidence and approval. |
| Acronyms | No acronym governance. | Acronyms & Abbreviations table with expansion, localized expansion, context, related Term ID, status, and owner. |
| Canonical examples and semantic evidence | No examples or links to invariants/states/contracts. | Canonical Examples & Semantic Links table tying each Active term to example, counterexample, and authoritative invariant/state/contract references, or `N/A because ...`. |
| Normative vocabulary | Lists `MUST` (`SHALL`), `MUST NOT` (`SHALL NOT`), `SHOULD`, `MAY`, but does not explain ISO/Volere differences or `SHALL` alias status. | Explicit mapping to ISO `shall`/`shall not`/`should`/`may`, case-sensitive CaTDD token rules, `SHALL` as standards alias only, and documented deliberate divergence from ISO's `must` caution. |
| Bilingual/localized mirrors | No identity-parity rule. | Localized labels and definitions may translate, while Term IDs, status, contexts, mapping IDs, and Decision IDs remain identical across mirrors. |
| Validation and review | Three broad Sync & Review bullets; tests check only section presence. | Numbered `TF-01..TF-12` fitness rules with deterministic vs semantic review distinctions, explicit placeholder rules, reusable review checklist, and new contract assertions. |
| Compatibility boundary | Existing CaTDD model formula and required sections are asserted by repository tests. | Preserve the formula, architecture-oriented ownership, Core System Concept Model, states/value sets, Sync & Review Rules, and Usage Example while adding governance sections. |

### Root-Cause Hypotheses and Disconfirming Checks

| # | Hypothesis | Confidence | Disconfirming Check |
| --- | --- | --- | --- |
| 1 | The original template was optimized to satisfy the EPIC language gate with a small glossary table, not to support full terminology governance over time. | high | Current template has `SPEC` formula and `EPIC I2.1`/`E1.3/E1.4` references, but no Term ID, lifecycle, or revision history. |
| 2 | A single `Bounded Context / Scope` cell under-models DDD's context boundary, allowing the same word to mean different things without an explicit context-map translation. | high | `LearningDomain-Driven-Design.pdf` and `ImplementingDomain-Driven-Design.pdf` require context-scoped meaning and Context Maps; current template has no translation table. |
| 3 | Without an approved-definition/decision log, ambiguity can disappear from the glossary without traceable resolution. | high | Current template has `Source / Owner` only; `HiddenLens` and Volere require documented interpretation and approval. |
| 4 | The current `SHALL` parenthetical invites normative-token drift against CaTDD's own uppercase token contract and ISO/Volere wording. | medium | Current table writes `MUST` (`必须` / `SHALL`) without stating whether `SHALL` is an alias, an equivalent, or a competing canonical token. |
| 5 | Existing tests cannot detect incomplete or contradictory terminology governance because they assert section presence rather than governance schema. | high | `scripts/test_readme_templates.sh` checks only `Core System Concept Model`; `scripts/test_metaspec_workspace.sh` checks the `SPEC` formula. |

### Issue Insight Map

| Insight Type | Insight | Evidence | Confidence | Disposition |
| --- | --- | --- | --- | --- |
| Requirement insight | The template must govern term identity, meaning, ownership, lifecycle, translation, examples, normative wording, and review fitness—not merely list a glossary. | Candidate B choice; DDD/Volere/ISO/EPIC sources | high | Acceptance criteria `Typical-01..05` |
| Architecture/design insight | Use focused tables rather than one oversized term table: Term Register, Lifecycle, Cross-Context Translation, Acronyms, Decision Log, Examples/Links, and Fitness Rules. | Current wide-table limitations + usability risk | high | Template structure; `AC-Typical-01..04` |
| Test insight | Existing template tests must be extended with deterministic checks for required headings, fields, enums, placeholders, ISO mapping, and preserved legacy sections. | `scripts/test_readme_templates.sh` | high | `AC-Typical-04..05` and `AC-Fault-01` |
| Risk insight | Full governance can become documentation theater unless missing values use explicit `N/A because ...` / `TBD by ...` and deterministic vs semantic checks are separated. | Previous template conventions + EPIC fitness discussion | high | `AC-Typical-04`, `AC-Edge-01..02`, `AC-Misuse-01` |
| Process insight | B must define a stable template contract before A rewrites `README_UbiLangUSER.md`; coupling A into B would destroy review boundaries. | Developer sequencing instruction | high | Non-goal + dependency trace to issue A |

### Affected Users and Surfaces

- CaTDD maintainers who own the portable SpecCoding templates.
- Project architecture authors who instantiate `README_UbiLang.md` via `SPEC_takeArchDesign` / `SPEC_updateArchDesign`.
- Reviewers and CodeAgents who check terminology consistency in `SPEC_reviewUserStory`, `SPEC_reviewArchDesign`, `SPEC_reviewDetailDesign`, and `SPEC_reviewProductCodes`.
- Project teams maintaining localized mirrors such as `README_UbiLang_ZH.md`.
- Canonical tracked surface: `slashCommands/templates/README_UbiLangTemplate.md`.
- Validation surface: `scripts/test_readme_templates.sh` and existing compatibility checks in `scripts/test_metaspec_workspace.sh`.
- Lifecycle records: `README_UserStories.md`, this story, and the archived issue.

### Hidden Assumptions and Implied Requirements

- The English template remains the canonical template; no new localized template file is required in B.
- "Bilingual parity" means localized instantiations keep the same Term IDs, statuses, contexts, mapping IDs, and Decision IDs while localizing labels/definitions.
- "Machine-checkable fitness rules" means explicit deterministic checks documented in the template and verified by `scripts/test_readme_templates.sh`; a standalone linter for instantiated project documents is a follow-up, not part of B.
- Existing CaTDD sections and the `SPEC = youWantR + iWhyD + aiHowC` formula remain mandatory and compatible with `scripts/test_readme_templates.sh` and `scripts/test_metaspec_workspace.sh`.
- The canonical template lives under `slashCommands/templates/`; `.catdd/slashCommands/templates/` is generated/ignored and must not become a separately committed authority.
- RefDocs provide principles and standards; no long passages from books, standards, or papers may be copied verbatim.

---

## Example Mapping

| Card | ID | Content | Trace / Decision |
| --- | --- | --- | --- |
| Yellow Story | `US-catddMaintainer-refineUbiLangTemplateGovernance` | Refine `README_UbiLangTemplate.md` into a full terminology-governance contract | Analyzed issue B + developer Candidate B selection |
| Blue Rule | `RULE-01` | Within one Bounded Context, a term has exactly one meaning; synonyms are explicitly rejected. | DDD, `define-ubiquitous-language` |
| Blue Rule | `RULE-02` | Reusing a label across Bounded Contexts requires an explicit Cross-Context Term Translation row with mapping pattern, meaning difference, and owner. | DDD Context Maps, `define-bounded-contexts` |
| Blue Rule | `RULE-03` | Every term has a stable unique Term ID (`UBI-<nnn>`) and lifecycle status; IDs are never reused, and deprecated/retired terms name a replacement or `N/A because ...`. | EPIC stable identifiers + evolving terminology evidence |
| Blue Rule | `RULE-04` | Every Active term has a non-empty exact definition, Bounded Context, Source/Decision, and Owner/Approver. | Volere glossary + HiddenLens decision provenance |
| Blue Rule | `RULE-05` | CaTDD uppercase `MUST`/`MUST NOT`/`SHOULD`/`SHOULD NOT`/`MAY` remain canonical; their ISO `shall`/`shall not`/`should`/`may` mapping is explicit, `SHALL` is an alias only, and weak lowercase modals in obligations are invalid. | ISO/IEC/IEEE 29148 + CaTDD `EPIC E1.4` |
| Blue Rule | `RULE-06` | Acronyms map to one canonical expansion per Bounded Context and may link to a Term ID. | Volere Section 4a + architecture glossary practice |
| Blue Rule | `RULE-07` | Ambiguous definitions are recorded with approved interpretation, rejected alternative, evidence, approver, date, and status. | HiddenLens + Volere agreed definitions |
| Blue Rule | `RULE-08` | Every Active core term links to a canonical example, counterexample, and invariant/state/contract, or `N/A because ...`, without duplicating authoritative design documents. | Specification by Example + SeGa/PBT/AttackTrees |
| Blue Rule | `RULE-09` | Localized mirrors preserve identities and governance metadata while allowing localized labels and definitions. | EPIC consistency + repository EN/ZH mirror convention |
| Blue Rule | `RULE-10` | The full glossary lives in `README_UbiLang.md`; `projectContext.md` holds only a `REFERENCE` link. | Existing CaTDD contract + EPIC zero-duplication rule |
| Blue Rule | `RULE-11` | Missing cells/sections use `N/A because <reason>` or `TBD by <owner/date or milestone>`; `TF-01..TF-12` state the fitness rules explicitly. | Existing placeholder discipline + EPIC fitness functions |
| Blue Rule | `RULE-12` | Reference content is synthesized and traceable; no fabricated approvals or claims of runtime enforcement without real tests. | Source integrity + honest verification |
| Green Example | `EX-01` | Illustrative term `UBI-001` = `Invoice`, Active, Entity, Billing context, exact definition, forbidden aliases `Bill`/`Statement`, `Source / Decision = D-001`, `Owner / Approver = Billing Domain Owner`; canonical example `Finalized bill for fulfilled order`, counterexample `Draft cart`, linked invariant `K-BILL-01`. | `AC-Typical-01`, `AC-Typical-03` |
| Green Example | `EX-02` | `UBI-010` `Order` in Sales Context and `UBI-020` `Order` in Fulfillment Context use an ACL translation: Sales Order is the customer commitment; Fulfillment Order is the pick-pack-ship work order; labels are never used interchangeably without context. | `AC-Typical-02` |
| Green Example | `EX-03` | `SLA` is defined once in Operations Context as `Service Level Agreement` with localized expansion `服务级别协议`, related Term ID `UBI-030`, Active status, and Owner `Operations Lead`. | `AC-Typical-02` |
| Green Example | `EX-04` | Decision `D-001` records the question `Does Active Order mean paid or shipped?`, approved interpretation `Accepted and paid; shipped is Fulfilled`, rejected alternative `Any non-cancelled order`, evidence, approver, date, and `Approved` status. | `AC-Typical-02` |
| Green Example | `EX-05` | `UBI-040` `Account` in Billing is marked Deprecated with replacement `UBI-050` `Customer`; the lifecycle row records the change, evidence, approver, and date; `UBI-040` is not reused. | `AC-Typical-01` |
| Green Example | `EX-06` | A localized mirror renders `UBI-001` as `Invoice` and `发票`, preserving the same Term ID, Active status, Billing Context, mapping references, and Decision ID `D-001`. | `AC-Edge-01` |
| Green Example | `EX-07` | Normative mapping documents `MUST` → ISO `shall`, `MUST NOT` → ISO `shall not`/prohibition, `SHOULD` → conditional ISO `should` preference, `MAY` → ISO `may`, and flags unbacked lowercase `should` in an AC as `SMELL-MODAL`. | `AC-Typical-03` |
| Green Example | `EX-08` | A small English-only, single-context project has one active term and no acronyms, cross-context mappings, ambiguity decisions, or semantic links; non-applicable sections retain their headings and use `N/A because ...`; all required term-row cells are complete. | `AC-Typical-04`, `AC-Edge-01`, `AC-Edge-02` |
| Green Example | `EX-09` | After the template update, `scripts/test_readme_templates.sh` verifies new governance headings, columns, enums, `TF-*` rules, placeholders, ISO mapping, and preserved `SPEC` formula; the `Usage Example` still instantiates into a temporary file. | `AC-Typical-04`, `AC-Typical-05`, `AC-Fault-01` |
| Green Counter-Example | `CEX-01` | Two rows use `UBI-001`, a deprecated term's ID is reused, or two Active terms use the same canonical label in one Bounded Context. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-02` | `Order` means two different things inside one context, or the same label appears in Sales and Fulfillment without a Cross-Context Term Translation row. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-03` | An Active term omits definition/owner/approver/source; a retired term omits its replacement/reason; or `SLA` has two expansions in one context. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-04` | A mandatory obligation uses lowercase `should` or `might`, `SHALL` is presented as a competing canonical token, or `MUST`/`MUST NOT` evidence is missing. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-05` | A localized mirror changes `UBI-001` to `UBI-001-ZH` or changes status, Bounded Context, mapping ID, or Decision ID. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-06` | The template pastes long book/standard passages instead of synthesizing rules, or records an approver/date/decision with no evidence. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-07` | The update removes the `SPEC` formula, Core System Concept Model, states/value sets, or Usage Example, or edits `README_UbiLangUSER.md`, `README_UbiLang.md`, `README_UbiLang_ZH.md`, commands, or installer surfaces. | `AC-Misuse-01`, `AC-Fault-01` |
| Green Counter-Example | `CEX-08` | A required cell is blank or contains bare `TBD` without owner/date/milestone; a non-applicable section is silently empty instead of `N/A because ...`. | `AC-Misuse-01` |
| Green Counter-Example | `CEX-09` | A reference source is missing or contradictory, a required existing section is broken, or `scripts/test_readme_templates.sh` fails after the edit. | `AC-Fault-01` |
| Pink Question | `Q-01` | Does B require a standalone runtime validator for instantiated `README_UbiLang.md` files? | `no` — non-blocking; B documents fitness rules and tests the template schema; runtime validator is a follow-up |
| Pink Question | `Q-02` | Does B migrate the existing `README_UbiLang.md` / `README_UbiLang_ZH.md` instances to the new schema? | `no` — non-blocking; separate migration follow-up |
| Pink Question | `Q-03` | Does B update `README_UbiLangUSER.md` or install `CaTDD_UbiLang.md`? | `no` — non-blocking; issue A depends on B closing first |

**Example Mapping Decision:** Ready

---

## Visual Model

```mermaid
flowchart TD
  A["Identify term and Bounded Context"] --> B{"Term already exists?"}
  B -->|"Yes"| C["Reuse stable Term ID and update lifecycle"]
  B -->|"No"| D["Allocate new unique Term ID"]
  C --> E["Record exact definition, forbidden aliases, source/decision, and owner/approver"]
  D --> E
  E --> F{"Used across contexts or localized?"}
  F -->|"Yes"| G["Add context translation and preserve identity in localized mirror"]
  F -->|"No"| H["Record N/A because reason"]
  G --> I["Add acronym, ambiguity decision, canonical example, and semantic links"]
  H --> I
  I --> J{"Status Deprecated or Retired?"}
  J -->|"Yes"| K["Record replacement or N/A because reason in lifecycle history"]
  J -->|"No"| L["Apply TF-01..TF-12 and review"]
  K --> L
```

### Model Gap Analysis

| # | Gap Found | Question |
| --- | --- | --- |
| 1 | The template is Markdown; it cannot execute `TF-01..TF-12` on an instantiated project document by itself. | Should a standalone validator be added? Deferred; B defines explicit rules and asserts the template schema through `scripts/test_readme_templates.sh`. |
| 2 | Existing project `README_UbiLang.md` and `README_UbiLang_ZH.md` instances use the old schema. | Should they be migrated now? No; tracked as a follow-up so B remains a template-only change. |
| 3 | Semantic duplicate detection cannot be fully deterministic from Markdown alone. | The template distinguishes exact deterministic checks (IDs, labels, enums, required fields) from semantic review checks (meaning overlap, definition quality, unsupported claims). |

---

## Input and Output Dictionary

| Element | Kind | Type / Format | Required | Allowed Values / Limits | Producer | Consumer | Validation / Question |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `pending_issue` | input | Markdown file path | yes | `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md` | `SPEC_importIssue` / maintainer | `SPEC_analyzeIssue` / implementer | Must remain traceable from this story. |
| `reference_candidates` | input | Markdown/PDF/EPUB paths | yes | Selected DDD, Volere, ISO 29148, EPIC, and supporting `refDocs` sources | Repository maintainer | Template author | Cite principles; do not copy long source passages. |
| `README_UbiLangTemplate.md` | output | Markdown path | yes | `slashCommands/templates/README_UbiLangTemplate.md` | CaTDD maintainer | Project architecture authors / CodeAgents | Must preserve existing tests and add full governance sections. |
| `Term ID` | output | string | yes for every term | Pattern `UBI-<nnn>`; globally unique; never reused | Project term owner | All SPEC and code references | Duplicate/reused ID fails review. |
| `Status` | output | enum | yes for every term | `Proposed` / `Active` / `Deprecated` / `Retired` | Project term owner | Review gates | Deprecated/retired requires replacement or `N/A because ...`. |
| `Context Mapping Pattern` | output | enum | yes when context translation exists | `ACL` / `OHS` / `PL` / `Conformist` / `Partnership` / `Shared Kernel` | Context owner | Architecture and review gates | Must state source/target context, terms, meaning difference, owner. |
| `Normative Token` | output | enum | yes for normative wording | `MUST` / `MUST NOT` / `SHOULD` / `SHOULD NOT` / `MAY` | CaTDD contract | Story/design/test authors | Case-sensitive; `SHALL` is a standards alias only. |
| `scripts/test_readme_templates.sh` | output | POSIX shell contract test | yes | Existing script plus new deterministic assertions | Maintainer | CI / reviewers | Must pass and preserve compatibility assertions. |

---

## CaTDD-AC - P0-Functional (`MUST`)

### Typical (ValidFunc)

#### US-261220.212534-AC-Typical-01: Stable Term Registry and Lifecycle

- **FROM**
  - **Example:** `EX-01`, `EX-05`
  - **Rule:** `RULE-01`, `RULE-03`, `RULE-04`
- **GIVEN**
  - The current `README_UbiLangTemplate.md` and the Candidate-B governance scope
  - **AND** accepted domain-terminology guidance from DDD, Volere, ISO/IEC/IEEE 29148, and EPIC
- **WHEN**
  - The maintainer revises the template's term-registry and lifecycle sections
- **THEN**
  - The template `MUST` define a term register with stable `Term ID`, canonical English label, localized label, `Status` (`Proposed` / `Active` / `Deprecated` / `Retired`), concept role, Bounded Context, exact definition, forbidden synonyms/aliases, source/decision, and owner/approver
  - The template `MUST` define Term IDs as unique, stable, never reused, and expressed by the `UBI-<nnn>` placeholder
  - The template `MUST` include a Term Lifecycle & Revision History table with date, Term ID, change type, previous-to-current value, replacement Term ID, evidence/decision, and approver
  - The template `MUST` require a replacement Term ID or `N/A because <reason>` for every Deprecated or Retired term and `MUST` preserve one meaning per term within a Bounded Context while rejecting synonyms
- **COUNTER**
  - Duplicate or reused Term IDs, missing status/owner/definition, two meanings for one term inside the same Bounded Context, or a deprecated/retired term without replacement or reason `MUST NOT` pass

**Open Questions:** None

#### US-261220.212534-AC-Typical-02: Cross-Context Translation, Acronyms, and Definition Decisions

- **FROM**
  - **Example:** `EX-02`, `EX-03`, `EX-04`
  - **Rule:** `RULE-02`, `RULE-06`, `RULE-07`
- **GIVEN**
  - A project has terms used across Bounded Contexts, acronyms, or ambiguous definitions
- **WHEN**
  - The template is instantiated to govern those terms
- **THEN**
  - The template `MUST` include a Cross-Context Term Translation table containing source context, source Term ID, target context, target Term ID/label, context mapping pattern, meaning difference/translation rule, and owner
  - The template `MUST` restrict context mapping patterns to `ACL`, `OHS`, `PL`, `Conformist`, `Partnership`, and `Shared Kernel`
  - The template `MUST` include an Acronyms & Abbreviations table containing abbreviation, canonical expansion, localized expansion, Bounded Context, related Term ID, status, and owner
  - The template `MUST` include a Definition & Ambiguity Decision Log containing Decision ID, Term ID(s), ambiguous question/conflict, approved interpretation, rejected alternative, evidence/source, approver, date, and decision status (`Open` / `Approved` / `Superseded`)
  - The template `MUST` state that the same label may appear in different Bounded Contexts only through an explicit translation row that records the meaning difference and mapping pattern
- **COUNTER**
  - Reusing the same label across contexts without translation, giving one acronym multiple expansions in one context, or recording an ambiguity decision without evidence, approver, or rejected alternative `MUST NOT` pass

**Open Questions:** None

#### US-261220.212534-AC-Typical-03: Canonical Examples, Semantic Links, and Normative Mapping

- **FROM**
  - **Example:** `EX-01`, `EX-07`
  - **Rule:** `RULE-05`, `RULE-08`
- **GIVEN**
  - Active domain terms and CaTDD's controlled normative vocabulary
- **WHEN**
  - The template defines examples, semantic links, and normative wording
- **THEN**
  - The template `MUST` include a Canonical Examples & Semantic Links table with Term ID, canonical example, counterexample, and linked invariant/state/contract, and every Active core term `MUST` have a row or `N/A because <reason>`
  - The template `MUST` require links to authoritative design/test surfaces rather than duplicating full invariants, state machines, or contracts
  - The template `MUST` retain `MUST`, `MUST NOT`, `SHOULD` / `SHOULD NOT`, and `MAY` as the canonical CaTDD normative tokens
  - The template `MUST` document the mapping: `MUST` ↔ ISO `shall`, `MUST NOT` ↔ ISO `shall not`/prohibition, `SHOULD` ↔ conditional preference, `MAY` ↔ optional allowance; `SHALL` / `SHALL NOT` are standards citation aliases only, not competing canonical tokens
  - The template `MUST` state that the uppercase tokens are case-sensitive, document CaTDD's deliberate RFC-style `MUST` divergence from ISO's caution about `must`, and reject unbacked lowercase `should` / `might` / `could` in obligations as `SMELL-MODAL`
- **COUNTER**
  - An Active term without an example/link disposition, `SHALL` as a competing canonical token, lowercase weak modals in obligations, or an undocumented ISO/Volere divergence `MUST NOT` pass

**Open Questions:** None

#### US-261220.212534-AC-Typical-04: Terminology Fitness Rules and Review Discipline

- **FROM**
  - **Example:** `EX-08`, `EX-09`
  - **Rule:** `RULE-03`, `RULE-09`, `RULE-10`, `RULE-11`, `RULE-12`
- **GIVEN**
  - A project instantiates or reviews the refined template
- **WHEN**
  - The template's terminology fitness rules are applied
- **THEN**
  - The template `MUST` include numbered `TF-01..TF-12` rules covering unique IDs, one canonical label/meaning per Bounded Context, active canonical/forbidden non-overlap, required fields/status, lifecycle replacement, acronym uniqueness, context mapping patterns, localized identity parity, placeholder discipline, `projectContext.md` reference-only rule, normative-token discipline, and source/approver traceability
  - `TF-01..TF-12` `MUST` distinguish deterministic checks (for example ID format/uniqueness, enum membership, required columns, placeholder syntax) from semantic review checks (for example whether two definitions overlap in meaning)
  - The template `MUST` require `N/A because <reason>` for intentionally non-applicable content and `TBD by <owner/date or milestone>` for unknown facts, and `MUST` forbid blank required cells or bare `TBD`
  - The template `MUST` preserve the zero-duplication rule: the full glossary lives in `README_UbiLang.md` and `.catdd/metaspec/projectContext.md` contains only a `REFERENCE` link
- **COUNTER**
  - A template without numbered fitness rules, a required cell left blank, unowned `TBD`, false claims of runtime enforcement without a real test or validator, or glossary duplication in `projectContext.md` `MUST NOT` pass

**Open Questions:** None

#### US-261220.212534-AC-Typical-05: Compatibility, Usage Example, and Template Contract Tests

- **FROM**
  - **Example:** `EX-09`
  - **Rule:** `RULE-11`, `RULE-12`
- **GIVEN**
  - The canonical tracked template `slashCommands/templates/README_UbiLangTemplate.md` and the existing `scripts/test_readme_templates.sh`
- **WHEN**
  - The maintainer updates the template and its contract test
- **THEN**
  - The template `MUST` preserve the `SPEC = youWantR + iWhyD + aiHowC` model, architecture-oriented ownership and lifecycle instructions, `## 2. Core System Concept Model`, enumerated states/value sets, Sync & Review Rules, and `## Usage Example`
  - The template `MUST` update `## Usage Example` to show instantiation and inspection of the governance sections
  - `scripts/test_readme_templates.sh` `MUST` assert the new headings, required columns, status/context/decision enums, `TF-01..TF-12` rules, placeholder syntax, ISO mapping, and existing compatibility assertions
  - The implementation `MUST` update only the canonical tracked template and contract test for this story; it `MUST NOT` modify `README_UbiLang.md`, `README_UbiLang_ZH.md`, `README_UbiLangUSER.md`, `README_UbiLangDEV.md`, commands, installer surfaces, or the ignored `.catdd/slashCommands/templates/` copy
- **COUNTER**
  - Removing or renaming an existing required section or formula, leaving the template test unchanged, failing to update the Usage Example, or modifying out-of-scope USER/project/installer artifacts `MUST NOT` pass

**Open Questions:** None

### Edge (ValidFunc)

#### US-261220.212534-AC-Edge-01: Localized Mirrors and Optional Governance Sections

- **FROM**
  - **Example:** `EX-06`, `EX-08`
  - **Rule:** `RULE-09`, `RULE-10`, `RULE-11`
- **GIVEN**
  - A project has a localized mirror, or it has no entries for optional sections such as acronyms, cross-context translation, ambiguity decisions, or semantic links
- **WHEN**
  - The template is instantiated or synchronized
- **THEN**
  - A localized mirror `MAY` translate canonical labels and definitions, but it `MUST` preserve the same Term IDs, lifecycle statuses, Bounded Contexts, context mapping IDs, and Decision IDs
  - Every optional governance section `MUST` remain represented with `N/A because <reason>` or a valid `TBD by <owner/date or milestone>` entry rather than a silent blank
  - The full glossary `MUST` remain in the project UbiLang document; `projectContext.md` `MUST NOT` duplicate it
- **COUNTER**
  - Changing Term IDs or governance metadata in a localized mirror, deleting required headings, or leaving silent blank sections `MUST NOT` pass

#### US-261220.212534-AC-Edge-02: Small Single-Context English-Only Project

- **FROM**
  - **Example:** `EX-08`
  - **Rule:** `RULE-11`
- **GIVEN**
  - A small single-context project has one or two terms, English-only labels, no acronyms, and no cross-context translations
- **WHEN**
  - The template is instantiated for that project
- **THEN**
  - All required governance headings `MUST` remain present; non-applicable entries `MUST` use `N/A because <reason>`; the active term rows `MUST` contain complete required metadata
  - The project `MAY` keep the localized-term value as `N/A because English-only` or repeat the English label, while retaining the same Term ID and status
- **COUNTER**
  - Omitting mandatory headings, leaving silent blanks, or forcing invented acronym/translation rows `MUST NOT` pass

### Misuse (InvalidFunc)

#### US-261220.212534-AC-Misuse-01: Governance-Violating Drafts Must Be Rejected

- **FROM**
  - **Example:** `CEX-01` through `CEX-08`
  - **Rule:** `RULE-01` through `RULE-12`
- **GIVEN**
  - A draft contains duplicate or reused Term IDs, two Active same-label meanings in one context, active canonical/forbidden overlap, missing required fields, untraced acronyms or mappings, localized identity drift, unbacked weak modals, fabricated evidence, copied source passages, or blank placeholders
- **WHEN**
  - Template guidance or the responsible review evaluates the draft
- **THEN**
  - The template `MUST` explicitly identify each condition as invalid and the review `MUST` reject the draft, citing the offending Term ID or `TF` rule and the required correction
- **COUNTER**
  - A valid partial project using explicit `N/A because <reason>` entries and verified replacement terms `MUST NOT` be rejected as misuse

### Fault (InvalidFunc)

#### US-261220.212534-AC-Fault-01: Source, Compatibility, or Contract Failure Must Stop Completion

- **FROM**
  - **Example:** `CEX-09`, `EX-09`
  - **Rule:** `RULE-12`
- **GIVEN**
  - A selected reference source is missing, unreadable, or materially contradictory, an existing required template invariant is broken, or `scripts/test_readme_templates.sh` fails
- **WHEN**
  - The maintainer attempts to complete or close the template refinement
- **THEN**
  - Completion `MUST` stop, identify the failing source or test/invariant, preserve the last accepted template, and require explicit reconciliation before claiming completion
- **COUNTER**
  - Readable sources and a passing template/test contract `MAY` complete normally

---

## Business Rules

| ID | Rule | Type | Implied Functional Requirement |
| --- | --- | --- | --- |
| `RULE-01` | Within a single Bounded Context, an approved term has one meaning; synonyms are explicitly rejected. | Constraint | Provide canonical and forbidden-synonym fields and one-meaning review. |
| `RULE-02` | A label reused in another Bounded Context requires explicit context translation with a mapping pattern, meaning difference, and owner. | Constraint | Provide Cross-Context Term Translation governance. |
| `RULE-03` | Every term has a stable unique `UBI-<nnn>` Term ID and lifecycle status (`Proposed`, `Active`, `Deprecated`, `Retired`); IDs are never reused, and terminal terms name a replacement or `N/A because ...`. | Constraint | Provide Term ID, status, and lifecycle/revision history tables. |
| `RULE-04` | An Active term has a non-empty exact definition, Bounded Context, Source/Decision, and Owner/Approver. | Constraint | Make required term fields and provenance explicit. |
| `RULE-05` | CaTDD uppercase normative tokens are canonical; ISO mapping is explicit; `SHALL` is an alias only; weak lowercase modals in obligations are invalid. | Constraint | Expand the normative vocabulary table and mapping note. |
| `RULE-06` | Each acronym maps to one canonical expansion per Bounded Context and may link to a Term ID. | Constraint | Provide the Acronyms & Abbreviations table. |
| `RULE-07` | Ambiguous definitions are recorded with approved and rejected interpretations, evidence, approver, date, and status. | Constraint | Provide the Definition & Ambiguity Decision Log. |
| `RULE-08` | Each Active core term links to a canonical example, counterexample, and invariant/state/contract or a reasoned `N/A because ...`. | ActionEnabler | Provide Canonical Examples & Semantic Links and link rather than duplicate design details. |
| `RULE-09` | Localized mirrors keep stable identity/status/context/mapping/decision IDs while translating labels/definitions. | Constraint | State bilingual identity parity and keep the English template canonical. |
| `RULE-10` | The full glossary lives in `README_UbiLang.md`; `projectContext.md` holds only a `REFERENCE` link. | Constraint | Preserve the 200-line working-memory and zero-duplication contract. |
| `RULE-11` | Non-applicable content uses `N/A because <reason>`; unknown facts use `TBD by <owner/date or milestone>`; `TF-01..TF-12` are explicit. | Constraint | Add placeholders, fitness rules, and deterministic contract assertions. |
| `RULE-12` | Reference material is synthesized and traceable; no fabricated approvals or unsupported claims of runtime enforcement. | Constraint | Keep the template honest, licensable, and verifiable. |

**Business Rule Decision:** All rules explicit and confirmed through Candidate B selection and the imported issue.

---

## Sub-UserStory Candidates

| Candidate | CaTDD Class / Category | Why It Is Not In Main AC | Recommendation | Status |
| --- | --- | --- | --- | --- |
| Issue A: update `README_UbiLangUSER.md` using the refined template and prepare `CaTDD_UbiLang.md` for installation | P1 Design / Capability | Explicitly depends on B being analyzed, implemented, and closed; changing the USER vocabulary now would mix two audiences and violate the agreed sequence. | Analyze after B closes | deferred |
| Migrate existing project `README_UbiLang.md` / `README_UbiLang_ZH.md` instances to the new schema | P1 Design / Capability | B owns the template contract; rewriting the project's current glossary could introduce product-domain content changes and distract from template validation. | Open a follow-up issue after B | deferred |
| Add a standalone validator/linter for instantiated `README_UbiLang.md` files | P1 Design / Capability or P2 Quality / Robust | B defines machine-checkable template rules and contract tests but does not create a runtime validator. | Defer until template usage proves it necessary | deferred |
| Refresh local `.catdd/` self-install assets and generated adapters | P2 Compatibility | `.catdd/slashCommands/` is ignored/generated; source template and tests are the tracked authority. | Use the normal installer/refresh path after acceptance | deferred |

**Split Decision:** Keep Candidate B as one atomic template-governance story. The template schema and its contract test must move together; issue A and instance migration remain separate follow-ups.

---

## Scope

### In scope

- Refine `slashCommands/templates/README_UbiLangTemplate.md` into the full Candidate-B terminology-governance contract.
- Extend `scripts/test_readme_templates.sh` with deterministic assertions for the refined template.
- Register the story and ACs, archive the analyzed issue, and preserve source-to-story traceability.

### Non-goals

- Updating `README_UbiLang.md`, `README_UbiLang_ZH.md`, `README_UbiLangUSER.md`, or `README_UbiLangDEV.md` content.
- Creating or installing `CaTDD_UbiLang.md` (issue A).
- Changing `methodPrompts/`, `slashCommands/commands/`, flow documents, or installer behavior.
- Creating a localized template file or a standalone runtime validator.
- Modifying or committing the ignored `.catdd/slashCommands/templates/` copy.
- Copying long passages or tables from `refDocs` sources into the template.

---

## Story Completion Conditions (`EPIC E3.4`)

| Completion Dimension | Requirement (`MUST` hold before `SPEC_closeUserStory`) |
| --- | --- |
| **Required `TestLevel`** | `UnitTesting` — deterministic source-contract verification of the portable Markdown template and repository test assertions. |
| **Required `TestScope` & Environment** | `mockSysRtm` (`testPassOnMock`) through offline POSIX shell file checks on repository paths and temporary copies; no network, LLM runtime, installer, or product runtime is required. `realSysRtm` is `N/A` because the SUT is documentation/template contract material. |
| **Required CaTDD Categories** | Mandatory P0 Functional: `Typical`, `Edge`, `Misuse`, `Fault`. P1/P2/P3 are not required for this template-only refinement. |
| **Required SPEC & Doc Surfaces** | `README_UserStories.md`, `slashCommands/templates/README_UbiLangTemplate.md`, `scripts/test_readme_templates.sh`, this story, and the archived analyzed issue. |
| **Not-Done Conditions (`MUST NOT close if`)** | Any P0 AC lacks GREEN evidence; `scripts/test_readme_templates.sh` or existing `test_metaspec_workspace.sh` compatibility fails; any required formula/section is removed; Candidate-B governance sections or `TF-01..TF-12` are missing; machine-checkable claims lack test assertions; or issue A/out-of-scope docs commands/installer are modified. |
| **Approved Deferrals** | Issue A (`README_UbiLangUSER.md` / `CaTDD_UbiLang.md`), migration of existing project UbiLang instances, standalone runtime validator, and `.catdd/` self-install refresh. |

---

## Risks & Assumptions

| # | Risk / Assumption | Severity | Mitigation / Clarification Needed |
| --- | --- | --- | --- |
| 1 | Adding many governance tables could make the template too long or too wide for practical use. | High | Use focused tables, concise field names, explicit `N/A because ...` rules, and a compact Usage Example; avoid duplicating authoritative architecture/state/contract content. |
| 2 | "Machine-checkable fitness rules" could be mistaken for an implemented runtime validator. | High | Separate deterministic template assertions from semantic review checks; explicitly defer a standalone instance validator. |
| 3 | Existing tests or commands may rely on exact headings or the `SPEC` formula. | High | Preserve existing sections and formula; run `scripts/test_readme_templates.sh` and `scripts/test_metaspec_workspace.sh` after editing. |
| 4 | Bilingual parity could imply creating a second template file. | Medium | Keep the English template canonical and express identity-parity rules for localized instantiations/mirrors only. |
| 5 | Source copyright or citation misuse could enter the template. | Medium | Synthesize principles, record source names in analysis, and never copy long passages from books/standards/papers. |
| 6 | Existing root `README_UbiLang.md` and `README_UbiLang_ZH.md` will not match the new template immediately. | Medium | Record migration as a follow-up; do not silently rewrite them in B. |

---

## Initial Acceptance Questions

| # | Question | Raised By | Blocks Ready? | Owner / Next Evidence | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Should B create a standalone validator for instantiated `README_UbiLang.md` files? | Scope/ToT review | no | Maintainer — follow-up candidate; B only documents rules and tests the template schema | answered: no |
| 2 | Should B migrate the existing project `README_UbiLang.md` and `README_UbiLang_ZH.md`? | Scope review | no | Maintainer — separate follow-up | answered: no |
| 3 | Should B update `README_UbiLangUSER.md` or create `CaTDD_UbiLang.md` now? | Sequencing review | no | Issue A must wait until B closes | answered: no |
| 4 | Does B require a localized template file? | Bilingual review | no | English template remains canonical; localized instantiations preserve stable IDs | answered: no |

**Gate:** This story is READY for `SPEC_openUserStory`: all blocking acceptance questions are answered, and non-blocking follow-ups are explicitly deferred.

---

## Ambiguity Warnings

| # | Smell Code | Ambiguous Term / Pattern | Found In Section | Clarifying Question |
| --- | --- | --- | --- | --- |
| 1 | `SMELL-VAGUE` | `effectively refine` / `from candidates` | Imported issue Expected Behavior | Resolved: Candidate B explicitly selects the full terminology-governance scope; all required sections and rules are enumerated. |
| 2 | `SMELL-BOUND` | `full governance` | Candidate B discussion | Resolved into `TF-01..TF-12` and explicit table columns/enums rather than an unbounded adjective. |
| 3 | `SMELL-MODAL` | `should` / `might` in candidate/proposal prose | Initial analysis | Resolved: mandatory AC outcomes use `MUST`/`MUST NOT`; `SHOULD` requires exception context; `SHALL` is alias only. |
| 4 | `SMELL-BRANCH` | Missing invalid-draft and failure paths | Initial issue | Resolved by `AC-Misuse-01` and `AC-Fault-01` plus `CEX-01..CEX-09`. |
| 5 | `SMELL-STATE` | Term lifecycle and status transitions | Candidate B lifecycle field | Resolved by `Proposed`/`Active`/`Deprecated`/`Retired`, lifecycle history, replacement/reason rules, and `AC-Typical-01`. |
| 6 | `SMELL-ACTOR` | Who owns the change? | Imported issue | Resolved: `catddMaintainer` is the story actor; project architecture authors, reviewers, and CodeAgents are downstream consumers. |
| 7 | `SMELL-RACE` | Concurrent terminology changes or localized divergence | Bilingual/lifecycle discussion | Addressed by stable Term IDs, lifecycle history, Decision IDs, and explicit localized identity parity rules; no runtime concurrency path is introduced. |

No unresolved ambiguity warnings remain.

---

## Traceability

| From → To | Link |
| --- | --- |
| This story → Raw input & `## Chat History` | `.catdd/spec/analyzedNews/20261220-refine-ubilang-template-from-refdocs-Issue.md` |
| Project story index | `README_UserStories.md` |
| Project ubiquitous language | `README_UbiLang.md` |
| Parent story | `N/A — top-level story` |
| Sub-UserStory candidate A | `.catdd/spec/pendingNews/20261220-install-catdd-ubilang-user-issue.md` |
| This story ID | `US-catddMaintainer-refineUbiLangTemplateGovernance` / `US-261220.212534` |


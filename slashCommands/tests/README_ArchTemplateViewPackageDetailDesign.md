# Architecture Template and View-Package Refinement Detail Design

This is the source-level detailed design for `US-catddMaintainer-refineArchTemplateViewPackage` (`US-261206.214402`). It defines exact template schemas, split-packaging criteria, placeholder discipline, unified cross-view correspondence, two-tier documentation roadmaps, and synchronized `SPEC_{take,update,review}ArchDesign` command contracts.

It is located under `slashCommands/tests/` following the repository's source-only contract design convention (matching [Product Requirements Detail Design](README_ProductRequirementsDetailDesign.md)), because this story modifies portable templates, slash commands, and template/contract tests without changing project runtime architecture or `methodPrompts/`.

## Story Context

- Story: `US-catddMaintainer-refineArchTemplateViewPackage` — Refine Architecture Template and Commands with View-Set Selection, View Packets, and Documentation Roadmaps
- StoryIdAlias: `US-261206.214402` (`CreatedAt: 2026-12-06T21:44:02+08:00`)
- Active story artifact: [Active Architecture Template Story](../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md)
- Paired task plan: [Active Architecture Template Tasks](../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory-Tasks.md)
- Archived source issue & BRAINSTORM dialogue: [Archived Architecture Template Issue](../../.catdd/spec/analyzedNews/20261206-refine-arch-template-view-package-Issue.md)
- Project story ledger: [MyCaTDD User Stories](../../README_UserStories.md)
- Project ubiquitous language: [CaTDD Ubiquitous Language](../../README_UbiLang.md)
- Authoritative verification design: [Architecture Template Detail Verification Design](README_ArchTemplateViewPackageDetailVerifyDesign.md)
- Architecture design status: Skipped / `N/A` (source-only portable template and slash-command contract refinement; verified in `SPEC_reviewUserStory` and Trajectory Row 3)

## Requirements

| Requirement | Source | Notes |
| --- | --- | --- |
| View-set-neutral outer template, stakeholder/concern/view depth & exclusion matrix, and 5-view-set pros/cons/applicable-scope comparison (C4 as recommended starter for ordinary software-centric systems) | `US-261206.214402-AC-Typical-01`, `RULE-01..03` | Must not hardcode C4 Level 1/2/3 as the sole organizing view headings |
| Standardized 8-element view packet, inline default, complexity-based linked-file split rule, and links to authoritative DetailDesign/VerifyDesign/StateDesign docs instead of duplication | `US-261206.214402-AC-Typical-02`, `US-261206.214402-AC-Edge-01`, `RULE-04`, `RULE-05`, `RULE-08` | Resolves `REQ-ADV-01` with concrete, testable split triggers and master-index rules |
| Explicit `N/A because <reason>` / `TBD by <owner/date or milestone>` placeholder discipline and unified cross-view element correspondence table (+ optional pairwise tables) | `US-261206.214402-AC-Typical-03`, `US-261206.214402-AC-Edge-02`, `RULE-06`, `RULE-07` | Forbids silent blank sections and unowned bare `TBD` |
| Two-tier documentation roadmap (`3b`): compact file-level reader/questions-answered column in `README_Template.md` + detailed Architecture Documentation Roadmap in `README_ArchDesignTemplate.md` | `US-261206.214402-AC-Typical-04`, `RULE-09` | Preserves `README.md` WHAT/WHY focus; zero view-packet duplication in `README_Template.md` |
| Synchronized `SPEC_takeArchDesign`, `SPEC_updateArchDesign`, and `SPEC_reviewArchDesign` commands, preserved legacy CaTDD sections, preserved `architecture_scope: verification_only` guard, and strict scope boundary | `US-261206.214402-AC-Typical-05`, `US-261206.214402-AC-Edge-02`, `US-261206.214402-AC-Misuse-01`, `US-261206.214402-AC-Fault-01`, `RULE-10`, `RULE-11` | Resolves `REQ-ADV-02`, `REQ-ADV-03`, and `REQ-ADV-04` |

## Outcome to Implementation Model

| Layer | Detail Design Answer |
| --- | --- |
| Outcome | Architects, developers, reviewers, and CodeAgents produce fit-for-purpose, domain-adaptable architecture specifications with unambiguous notation, explicit omissions/unknowns, element-level cross-view correspondence, and role/question-driven navigation across all CaTDD projects. |
| Outputs | Refined `slashCommands/templates/README_ArchDesignTemplate.md`, updated `slashCommands/templates/README_Template.md`, synchronized `slashCommands/commands/Px-SpecFlow/SPEC_{take,update,review}ArchDesign.md`, additive assertions in `scripts/test_readme_templates.sh`, and executable CaTDD source-contract suite `slashCommands/tests/arch_template_view_package_contract.sh` (+ companion readme). |
| Process | Author view-set selection and packaging rules first -> instantiate 8-element view packets (inline default or linked external files) -> enforce `N/A because ...` / `TBD by ...` placeholders and authoritative Detail/Verify links -> build unified cross-view correspondence (+ optional pairwise tables) -> route readers via two-tier documentation roadmaps -> gate in `SPEC_reviewArchDesign` (`PASS` / `REVISE` -> `SPEC_updateArchDesign`). |
| Scenarios | C4 starter selection (`Typical`), non-C4 Views & Beyond / Embedded-Media selection (`Edge`), linked multi-file view packets (`Edge`), `architecture_scope: verification_only` bypass (`Edge`), optional pairwise correspondence tables (`Edge`), unjustified C4 / missing notation key / silent blanks / duplicated DetailDesign rejection (`Misuse`), template-command drift / broken repository tests / out-of-scope mutation blocking (`Fault`). |
| Inputs | Approved active story (`US-261206.214402`), existing `README_ArchDesignTemplate.md`, `README_Template.md`, `SPEC_{take,update,review}ArchDesign.md`, and existing repository test invariants (`test_readme_templates.sh`, `product_requirements_contract.sh`, `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, `check_readme_mirror.sh`). |

## CaTDD-AC Traceability

Authoritative CaTDD-AC definitions live in [Active Architecture Template Story](../../.catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md) and are registered in [MyCaTDD User Stories](../../README_UserStories.md). All 9 ACs have complete `From / Given / When / Then / Counter` evidence with zero `AskWhy` blockers.

| AC ID | Authoritative Source | From Evidence | Counter Reference | Design Impact |
| --- | --- | --- | --- | --- |
| `US-261206.214402-AC-Typical-01` | Active story `## CaTDD-AC - P0-Functional` | `EX-01`, `EX-02`, `RULE-01..03` | Hardcoded C4 Level 1-3 or missing pros/cons/scope/depth/exclusion | Adds `## View-Set Selection and Packaging` (5-view-set comparison table + Stakeholder-Concern-View Candidate Matrix) and makes `## Architecture Views` view-set-neutral in `README_ArchDesignTemplate.md` |
| `US-261206.214402-AC-Typical-02` | Active story `## CaTDD-AC - P0-Functional` | `EX-02`, `EX-03`, `RULE-04`, `RULE-05`, `RULE-08` | Bare diagrams, missing packet elements, mandatory multi-file boilerplate, or duplicated DetailDesign | Adds reusable 8-element View Packet structure, inline default + concrete split criteria (`REQ-ADV-01`), and authoritative DetailDesign/VerifyDesign/StateDesign link slot |
| `US-261206.214402-AC-Typical-03` | Active story `## CaTDD-AC - P0-Functional` | `EX-03`, `EX-04`, `RULE-06`, `RULE-07` | Blank omitted sections, bare `TBD`, or missing element-level correspondence | Adds Placeholder Discipline (`N/A because ...`, `TBD by <owner/date or milestone>`) and `## Cross-View Element Correspondence` (unified table + optional pairwise note) |
| `US-261206.214402-AC-Typical-04` | Active story `## CaTDD-AC - P0-Functional` | `EX-05`, `RULE-09` | View-packet duplication in `README_Template.md`, broken WHAT/WHY focus, or missing roadmap tier | Adds visible `## When, Where, and Why` applicability table (`DD-REV-01` Option A) and `## Architecture Documentation Roadmap` to `README_ArchDesignTemplate.md`, plus 3-bullet `When / Where / Why` applicability header and `Primary Readers & Questions Answered` column in `README_Template.md` `## SPEC Docs` |
| `US-261206.214402-AC-Typical-05` | Active story `## CaTDD-AC - P0-Functional` | `EX-01`, `EX-02`, `EX-06`, `RULE-01`, `RULE-04`, `RULE-06`, `RULE-07`, `RULE-09`, `RULE-10` | C4-only commands, removed legacy template headings, or unverified edits | Synchronizes `SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, and `SPEC_reviewArchDesign.md`; preserves all existing CaTDD sections; extends `scripts/test_readme_templates.sh` + adds `arch_template_view_package_contract.sh` |
| `US-261206.214402-AC-Edge-01` | Active story `## CaTDD-AC - P0-Functional` | `EX-02`, `EX-06`, `RULE-02`, `RULE-03`, `RULE-05` | Rejecting valid non-C4 view sets or linked view-packet files | Explicitly permits non-C4 view sets and linked view-packet files across `README_ArchDesignTemplate.md` and `SPEC_{take,update,review}ArchDesign.md` |
| `US-261206.214402-AC-Edge-02` | Active story `## CaTDD-AC - P0-Functional` | `EX-04`, `EX-06`, `RULE-07`, `RULE-10` | Forcing product view packets under `verification_only`, breaking `product_requirements_contract.sh`, or forbidding pairwise tables | Preserves `architecture_scope: verification_only` guard (retaining `C4` token compatibility per `REQ-ADV-04`) and documents optional supplementary pairwise correspondence tables |
| `US-261206.214402-AC-Misuse-01` | Active story `## CaTDD-AC - P0-Functional` | `CEX-01..04`, `RULE-01`, `RULE-04`, `RULE-06`, `RULE-08` | Valid packets with explicit `N/A because ...`, `TBD by ...`, notation key, catalog, and links remain `PASS`-eligible | Adds explicit `REVISE` (`rework_route = SPEC_updateArchDesign`) gates in `SPEC_reviewArchDesign.md` for unjustified C4, missing notation key/catalog, silent blanks/bare `TBD`, and duplicated DetailDesign |
| `US-261206.214402-AC-Fault-01` | Active story `## CaTDD-AC - P0-Functional` | `CEX-01`, `CEX-05`, `RULE-10`, `RULE-11` | Synchronized in-scope source set passing all checks may complete | Contract test and repo validation scripts fail observably on template-command drift, broken legacy headings, link-label violations, or out-of-scope edits (`methodPrompts/`, sibling `20261206` issues) |

## Artifact Ownership and Lightweight Implementation Plan

| Artifact | Owner Layer | Planned Action (`MUST` stay within Candidate A scope) | Verification Surface |
| --- | --- | --- | --- |
| `slashCommands/templates/README_ArchDesignTemplate.md` | Template | Refine outer view structure to view-set-neutral; add visible `## When, Where, and Why` applicability table (`DD-REV-01` Option A), Architecture Documentation Roadmap, View-Set Selection & Packaging (5-view-set pros/cons/scope table + Stakeholder-Concern-View Candidate Matrix + inline/split heuristics & mandatory post-split/placeholder rules), 8-element View Packet template, Unified Cross-View Element Correspondence (+ optional pairwise note), and updated Usage Example / Review Checklist; preserve all existing CaTDD sections | `arch_template_view_package_contract.sh`, `scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh` |
| `slashCommands/templates/README_Template.md` | Template | Add concise 3-bullet `When / Where / Why` applicability header (`DD-REV-01` Option A) and compact file-level `Primary Readers & Questions Answered` column to `## SPEC Docs`; keep `## Maintenance Rule` WHAT/WHY focus intact | `arch_template_view_package_contract.sh`, `scripts/test_readme_templates.sh`, `scripts/test_documentation_contract.sh` |
| `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md` | Command | Replace C4-only mandates with view-set selection, 8-element view packets, inline/split packaging, placeholder discipline, DetailDesign linking, unified correspondence, and roadmap rules; preserve `define-bounded-contexts`, `define-ubiquitous-language`, and `architecture_scope: verification_only` (`C4` token retained) | `arch_template_view_package_contract.sh`, `scripts/test_readme_templates.sh`, `slashCommands/tests/product_requirements_contract.sh` |
| `slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md` | Command | Align revision steps, output contract, and conflict guard to maintain view-set rationale, inline/linked view packets, placeholder discipline, unified/pairwise correspondence, non-duplicated DetailDesign links, and roadmap sync | `arch_template_view_package_contract.sh`, `scripts/test_specflow_take_plan.sh` |
| `slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md` | Command | Replace C4-only checklist items with View-Set Selection, View-Packet & Packaging, Placeholder Discipline, Non-Duplication, Cross-View Correspondence, and Roadmap gates (`REVISE` -> `SPEC_updateArchDesign`); preserve `define-ubiquitous-language`, `Cross-Artifact Semantic-Delta Matrix` (`VIOLATED`), and `architecture_scope: verification_only` (`C4` token retained) | `arch_template_view_package_contract.sh`, `scripts/test_readme_templates.sh`, `scripts/test_specflow_take_plan.sh`, `slashCommands/tests/product_requirements_contract.sh` |
| `scripts/test_readme_templates.sh` | Repo Test | Keep every existing assertion unchanged; append additive heading checks for `## When, Where, and Why`, `## Architecture Documentation Roadmap`, `## View-Set Selection and Packaging`, `### Candidate View-Set Comparison`, `## Cross-View Element Correspondence`, and `Primary Readers & Questions Answered` | Direct execution (`bash scripts/test_readme_templates.sh`) |
| `slashCommands/tests/arch_template_view_package_contract.sh` and `arch_template_view_package_contract_readme.md` | Story Test | New offline, read-only POSIX shell CaTDD P0 test suite (`UnitTesting`, `mockSysRtm`) covering all 28 atomic TPs (`TP-01..TP-28`) across Typical, Edge, Misuse, and Fault | Direct execution (`sh slashCommands/tests/arch_template_view_package_contract.sh`) |

Explicit non-modification boundary (`RULE-11`, `REQ-ADV-03`): `methodPrompts/**`, installer scripts (`scripts/installCaTDD*.sh`), generated `.catdd/` / `.github/prompts/` / `.agents/skills/` adapters, unrelated legacy rows in `README_UserStories.md`, and the sibling `20261206` pending issues MUST NOT be modified by this story's implementation.

## Detailed Contract Specifications

### 1. `README_ArchDesignTemplate.md` Section Architecture

The refined template preserves every existing section required by CaTDD and `scripts/test_readme_templates.sh` in logical authoring order:

1. `## When, Where, and Why` (**new** — resolves `DD-REV-01` via developer-confirmed **Option A**: visible applicability table immediately after the intro paragraph):
   - Table columns: `Lens | Use This Template | Do NOT Use / Ownership Boundary`
   - **When**: Instantiate or update via `SPEC_takeArchDesign` / `SPEC_updateArchDesign` when an active story creates or changes bounded contexts, module/consuming-system context, architecture views, deployment/runtime placement, architecture quanta, ASRs/tactics, or ADR-grade structural trade-offs. Do NOT use for local detail/bug-fix stories with no boundary change (`SPEC_takeDetailDesign` directly), and `MUST NOT` create/update `README_ArchDesign.md` when `architecture_scope: verification_only` (which owns `README_ArchVerifyDesign.md` only).
   - **Where**: Place as committed team-shared `SPEC` (`iWhyD`) at project-root `README_ArchDesign.md` or `<module-or-submodule>/README_ArchDesign.md`; when `linked-file` split packaging triggers, place linked view-packet files beside it (`docs/arch/view-<ViewID>-<slug>.md` or sibling `README_ArchView_<ViewID>.md`) while keeping `README_ArchDesign.md` as master index. Never place under `.catdd/metaspec/` (`.catdd/spec/` / `.agents/metaspec/`), which stores workflow `metaspec`, not `SPEC`.
   - **Why**: Owns architectural `iWhyD` rationale, stakeholder-driven view selection, standardized 8-element view packets, and cross-view element correspondence in `SPEC = youWantR + iWhyD + aiHowC`. Does not replace `README.md` (project WHAT/WHY + file-level SPEC index), `README_UbiLang.md` (canonical vocabulary definitions), `README_DetailDesign.md` / `README_StateDesign.md` (exact APIs, schemas, state transitions), or `README_ArchVerifyDesign.md` / `README_DetailVerifyDesign.md` (verification topology and authoritative TP ledger).
2. `## Context` (preserved)
3. `## Architecture Documentation Roadmap` (**new** — Tier 2 detailed roadmap placed near top so readers immediately navigate by role and question)
   - Table columns: `Reader / Role | Questions Answered | Primary View Packet(s) | Related SPEC Docs`
   - Includes starter rows for New Developers / Maintainers, Integrators / QA Engineers, Operators / SREs, and Architects / Reviewers.
4. `## Core System Concepts & Bounded Contexts` (preserved — required by `test_readme_templates.sh`)
5. `## Module Context` (preserved)
6. `## Consuming-System Context` (preserved)
7. `## Architecture Goals` (preserved)
8. `## Stakeholders and Concerns` (preserved — feeds view selection)
9. `## Architecture Characteristic Derivation` (preserved — required by `test_readme_templates.sh`)
10. `## Architecturally Significant Requirements` (preserved)
11. `## Tactics and Tradeoffs` (preserved)
12. `## Architecture Quanta` (preserved — required by `test_readme_templates.sh`)
13. `## Px-SpecFlow Architecture-Oriented Coverage` (preserved — retains `Gated CaTDD Lenses / Categories (\`Source-of-Truth Gate\`)` required by `test_readme_templates.sh`)
14. `## View-Set Selection and Packaging` (**new** — precedes `## Architecture Views`)
    - `### Candidate View-Set Comparison` (5 mandatory rows with `View Set | Typical Views | Pros | Cons | Applicable Scope`):
      - **C4 (`Recommended starter` for ordinary software-centric systems)**
      - **Views & Beyond (Module / C&C / Allocation)**
      - **Rozanski & Woods Viewpoints**
      - **Kruchten 4+1**
      - **Embedded / Digital-Media Pipeline-Hardware-RTOS**
    - `### Stakeholder-Concern-View Candidate Matrix` (columns: `View ID | View Name & Viewpoint | Target Stakeholders | Primary Concerns Answered | Depth (\`none / overview / moderate / detailed\`) | Packaging (\`inline / linked-file\`) | Excluded-View Rationale (\`N/A because ...\` when \`none\`)`)
    - `### Packaging and Placeholder Discipline` (resolves `REQ-ADV-01` and `DD-ADV-01`):
      - **Default Packaging (`inline`)**: Author every non-`none` view packet inline under `## Architecture Views` in `README_ArchDesign.md`.
      - **Advisory Complexity Split Heuristics (`MAY` use `linked-file`)**: A project `MAY` split view packets into linked external files (e.g., `docs/arch/view-{{ViewID}}-{{slug}}.md` or sibling `README_ArchView_{{ViewID}}.md`) when any advisory complexity heuristic applies: (1) more than 4 selected views require `moderate` or `detailed` depth, (2) inline view packets would push `README_ArchDesign.md` past roughly 500 lines or degrade top-level navigation, or (3) distinct sub-teams independently own separate views/subsystems. These triggers are advisory guidance heuristics rather than rigid numeric mandates.
      - **Mandatory Post-Split Structural Invariants (`MUST`)**: Whenever `linked-file` packaging is used, `README_ArchDesign.md` `MUST` remain the authoritative master index owning `## Architecture Documentation Roadmap`, `## View-Set Selection and Packaging` (with explicit relative links to every `linked-file` packet), `## Cross-View Element Correspondence`, and `## Inter-View Consistency Checks`; every linked file `MUST` conform to the identical 8-element View Packet structure.
      - **Placeholder Discipline (`MUST`)**: Omitted/inapplicable sections `MUST` be written `N/A because <reason>` (never blank). Unknown architecture facts `MUST` be written `TBD by <owner/date or milestone>` (never blank or bare `TBD`).
      - **Authoritative Linking Rule (`MUST`)**: Detailed API signatures, payload schemas, state transition tables, error tables, and test-point ledgers `MUST` link to authoritative `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md` surfaces rather than being duplicated inside architecture view packets.
15. `## Architecture Views` (**refined to view-set-neutral**)
    - Removes hardcoded `### C4 Level 1: System Context View`, `### C4 Level 2: Container View`, `### C4 Level 3: Component View`, `### Runtime Execution View`, and `### Deployment View` headings.
    - Replaces them with view-set-neutral View Packet slots (`### View Packet {{V-01}}: {{View Name}} ({{Selected View Set / Viewpoint}})` and `### View Packet {{V-02}}: {{View Name}} ({{Selected View Set / Viewpoint}})`), each declaring all 8 mandatory elements:
      1. `Purpose & Intended Readers`
      2. `Primary Presentation` (Mermaid-renderable diagram matching the selected view set)
      3. `Notation Key` (explicit element shapes/styles and relationship line/arrow semantics)
      4. `Element and Relationship Catalog` (table: `Element / Relation | Type | Responsibility / Semantics | Owner / Quantum`)
      5. `Context` (inside vs. outside boundary and adjacent external actors/systems)
      6. `Interface and Behavior Links` (authoritative links to `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md` — no duplicated detail)
      7. `Variability Guide` (variation points, options, binding time, or `N/A because <reason>`)
      8. `Rationale` (structural trade-offs, linked `ADR-*` / `ASR-*`, or `TBD by <owner/date or milestone>`)
16. `## Module Boundaries` (preserved)
17. `## Dependencies` (preserved)
18. `## Data Flow` (preserved)
19. `## Cross-View Element Correspondence` (**new**)
    - `### Unified Cross-View Correspondence Table` (default; columns: `Canonical Concept / Module | Quantum (\`Q-ID\`) | Module / Static View Element | Runtime / C&C Element | Deployment / Install Unit | Other Selected View Element | Mapping Notes`)
    - `### Supplementary Pairwise Correspondence Tables (Optional)` (explicit rule permitting pairwise tables beneath the unified table for complex many-to-many mappings such as Module-to-RTOS-Task or Logical-Component-to-Hardware-Node)
20. `## Inter-View Consistency Checks` (preserved and extended with rows checking View-Selection completeness, View-Packet notation/catalog consistency, and Unified Cross-View Correspondence alignment)
21. `## Embedded and Digital Media Architecture Points` (preserved verbatim tokens `Embedded software` and `digital video/audio` required by `test_readme_templates.sh`)
22. `## Key Decisions` (preserved ADR-grade table)
23. `## Architecture Fitness Functions` (preserved with `Verification Route (\`CaTDD P0/P1/P2/P3 TP\` vs. \`Non-TC Arch-Fitness: Static / Monitor / Chaos / Manual\`)` required by `test_readme_templates.sh`)
24. `## Risks and Constraints` (preserved)
25. `## Usage Example` (preserved copy-instantiation command; updated expected output description)
26. `## Review Checklist` (updated for `When / Where / Why` applicability, view-set selection, 5-view-set pros/cons/scope, 8-element view packets, inline/split packaging, `N/A because ...` / `TBD by ...` placeholders, authoritative Detail/Verify links, unified cross-view correspondence, and documentation roadmap; preserves all existing ADR/ASR/quanta/fitness/risk checks)

### 2. `README_Template.md` Tier-1 Index Contract

Right below the intro paragraph (`DD-REV-01` Option A):
- Add a concise 3-bullet `When / Where / Why` applicability header:
  - **When**: Create or update via `SPEC_takeDetailDesign` when a story changes shared project/module positioning, ownership, public behavior, or the active set of SPEC docs.
  - **Where**: Place as committed team-shared `SPEC` at project-root `README.md` or `<module-or-submodule>/README.md` (never under `.catdd/metaspec/`).
  - **Why**: Owns `WHAT` the project/module is, `WHY` it exists, and the compact file-level SPEC router (`HOW/WHO/WHEN/WHERE` runbooks live in `README_UserGuide.md`; view-packet routing lives in `README_ArchDesign.md`).

Under `## SPEC Docs`:
- Table columns `MUST` become: `| File | Purpose | Primary Readers & Questions Answered |`
- Each existing SPEC doc row (`README_ArchDesign`, `README_UserStories`, `README_UserGuide`, `README_DetailDesign`, `README_CompatDesign`, `README_VerifyDesign`) `MUST` concisely state which reader role opens it and what top-level question it answers.
- `README_Template.md` `MUST NOT` list view-packet internals, notation keys, or diagram catalogs (owned exclusively by `README_ArchDesignTemplate.md`).
- `## Maintenance Rule` `MUST` remain focused on WHAT/WHY, ownership, public behavior, and compact file-level SPEC doc links/routing.

### 3. Synchronized `SPEC_*ArchDesign` Command Contracts

| Command | Required Contract Updates | Preserved Backward-Compatibility Invariants (`REQ-ADV-04`) |
| --- | --- | --- |
| `SPEC_takeArchDesign.md` | Step 1-3 ReACT, Builtin Skill Checklist, Worked Example, and Output Contract MUST drive view-set selection via the 5-view-set pros/cons/scope table (C4 as recommended starter for ordinary software-centric systems, non-C4 accepted when justified), stakeholder/concern/view depth (`none`/`overview`/`moderate`/`detailed`) & excluded-view rationale, 8-element view packets (inline default + complexity split rule with `README_ArchDesign.md` as master index), `N/A because ...` / `TBD by <owner/date or milestone>` placeholders, authoritative DetailDesign/VerifyDesign/StateDesign linking, unified cross-view correspondence (+ optional pairwise tables), and Architecture Documentation Roadmap (aligned with `README.md` `## SPEC Docs`). | Keep `define-bounded-contexts`, `define-ubiquitous-language`, `README_ArchDesignTemplate.md`, and `Conflict Guard` wording for `architecture_scope: verification_only` retaining `architecture_scope`, `verification_only`, `product`, and `C4` ("without requiring product C4 views, product view packets, or create/update `README_ArchDesign.md`"). |
| `SPEC_updateArchDesign.md` | CoT Pattern, ReACT Execution, Output Contract, and Conflict Guard MUST require revisions to update affected view-set selection rationale, inline or linked external view packets, placeholder discipline (`N/A because ...` / `TBD by ...`), unified/pairwise cross-view correspondence, authoritative DetailDesign/VerifyDesign links (removing duplicated detail), and Architecture Documentation Roadmap (plus flagging `README.md` `## SPEC Docs` sync if top-level SPEC docs changed). | Preserve `max_rework_attempts` (default `3`), `SPEC_reviewArchDesign` mandatory re-gating, and `README_ArchVerifyDesign.md` / promoted TP preservation rules. |
| `SPEC_reviewArchDesign.md` | Builtin Skill Gates, Output Contract, and Review Checklist MUST enforce four explicit gates returning `review_verdict = REVISE` (`rework_route = SPEC_updateArchDesign`) with section citation and pass condition: (1) View-Set Selection & Neutrality Gate (accept justified non-C4; reject unjustified C4 mandate or missing depth/exclusion), (2) View-Packet & Packaging Gate (8 mandatory elements, linked-file master-index integrity, reject duplicated DetailDesign/StateDesign/VerifyDesign interface or behavior definitions), (3) Placeholder Discipline Gate (reject silent blanks or bare `TBD` without `N/A because ...` / `TBD by <owner/date or milestone>`), and (4) Cross-View Correspondence & Roadmap Gate (unified table required for multi-view docs, optional pairwise permitted, roadmap aligned with `README.md` `## SPEC Docs`). | Keep `define-ubiquitous-language`, `Cross-Artifact Semantic-Delta Matrix` (`VIOLATED`), `SPEC_updateMadePlan` + `## Trajectory` handoff, and `Conflict Guard` wording for `architecture_scope: verification_only` retaining `architecture_scope`, `verification_only`, `product`, and `C4` ("without requiring product C4 views, view packets, or a product architecture document"). |

## Interface Design

| Interface | Caller / Owner | Input | Output | Error Behavior | Compatibility Note |
| --- | --- | --- | --- | --- | --- |
| `slashCommands/templates/README_ArchDesignTemplate.md` | `SPEC_takeArchDesign` / Architects | Project story, stakeholders, ASRs, domain context | Instantiated `README_ArchDesign.md` (+ optional linked view-packet files) | Missing/unknown cells fail `SPEC_reviewArchDesign` unless marked `N/A because ...` or `TBD by <owner/date or milestone>` | 100% additive/compatible with `scripts/test_readme_templates.sh` required headings and tokens |
| `slashCommands/templates/README_Template.md` | `SPEC_takeDetailDesign` / Maintainers | Project positioning, ownership, active SPEC docs | Instantiated `README.md` with compact file-level `## SPEC Docs` reader/question routing | Duplicating view-packet detail violates `## Maintenance Rule` | Preserves all existing headings and `## Usage Example` |
| `SPEC_takeArchDesign` -> `SPEC_reviewArchDesign` -> `SPEC_updateArchDesign` | `Px-SpecFlow` / Developer / CodeAgent | Active story, `projectContext.md`, `architecture_scope` (`product` default or `verification_only`), `README_ArchDesign.md` | Reviewed architecture spec + `review_verdict` (`PASS` / `REVISE` / `ASK` / `BLOCKED`) | `REVISE` routes to `SPEC_updateArchDesign` (`max_rework_attempts = 3`); `verification_only` routes strictly to `README_ArchVerifyDesign.md` | Retains `product_requirements_contract.sh` TC-008 tokens (`architecture_scope`, `verification_only`, `product`, `C4`) and `test_specflow_take_plan.sh` checks |
| `slashCommands/tests/arch_template_view_package_contract.sh` | Developer / CI | Repository root path (defaults to repo root) | Deterministic PASS/FAIL summary (`passed=N failed=0`) + exit code `0` / non-zero | Fails fast with TP/TC ID and offending file/section diagnostic on drift or missing contract | Offline, read-only on repo files, uses `mktemp -d` for negative/fault fixture simulations, zero network calls |

## Input and Output Dictionary

| Element | Structure / Primitive | Type / Format | Required | Allowed Values / Limits | Owner | Validation / Default |
| --- | --- | --- | --- | --- | --- | --- |
| `View Set` | Enum / table row | Markdown text | yes | `C4` (recommended starter for ordinary software-centric systems), `Views & Beyond (Module / C&C / Allocation)`, `Rozanski & Woods Viewpoints`, `Kruchten 4+1`, `Embedded / Digital-Media Pipeline-Hardware-RTOS` (or documented project-specific combination) | `README_ArchDesignTemplate.md` | Must compare Pros, Cons, Applicable Scope |
| `Depth` | Enum | Token | yes | `none`, `overview`, `moderate`, `detailed` | Stakeholder-Concern-View Candidate Matrix | `none` MUST supply `N/A because <reason>` |
| `Packaging` | Enum | Token | yes | `inline` (default), `linked-file` (when complexity split rule triggers) | `View-Set Selection and Packaging` | `linked-file` MUST link from `README_ArchDesign.md` master index |
| `View Packet Elements` | Fixed 8-part schema | Markdown subsections/fields | yes (every non-`none` view) | Purpose & Intended Readers, Primary Presentation, Notation Key, Element & Relationship Catalog, Context, Interface & Behavior Links, Variability Guide, Rationale | `README_ArchDesignTemplate.md` | Every omitted element uses `N/A because <reason>`; unknown uses `TBD by <owner/date or milestone>` |
| `Omitted Placeholder` | Formatted string | `N/A because <reason>` | conditional | Non-empty concrete reason after `N/A because` | Author / gated by `SPEC_reviewArchDesign` | Blank cell or bare `N/A` without reason is rejected |
| `Unknown Placeholder` | Formatted string | `TBD by <owner/date or milestone>` | conditional | Explicit owner plus date or milestone | Author / gated by `SPEC_reviewArchDesign` | Bare `TBD` without owner/date/milestone is rejected |
| `Cross-View Correspondence` | Unified table + optional pairwise tables | Markdown table(s) | yes (multi-view) | Canonical Concept/Module, `Q-ID`, Static/Module, Runtime/C&C, Deployment/Install, Other Selected View, Mapping Notes | `README_ArchDesignTemplate.md` | Supplementary pairwise tables `MAY` appear beneath unified table |
| `Documentation Roadmap` | Two-tier tables | Markdown tables | yes | Tier 1: file-level `Primary Readers & Questions Answered` in `README_Template.md`; Tier 2: view-packet/SPEC `## Architecture Documentation Roadmap` in `README_ArchDesignTemplate.md` | `README_Template.md` + `README_ArchDesignTemplate.md` | Tier 1 stays file-level; Tier 2 maps roles/questions to view packets |
| `architecture_scope` | Command input enum | `product` or `verification_only` | optional (`product` default) | `product` enforces full template & view-packet gates; `verification_only` scopes strictly to `README_ArchVerifyDesign.md` | `SPEC_takeArchDesign.md` / `SPEC_reviewArchDesign.md` | Backward-compatible with `product_requirements_contract.sh` TC-008 |

## Behavior Design

| Step | Actor / Component | Input | Action | Output / State Change | Failure Handling |
| --- | --- | --- | --- | --- | --- |
| 1 | Architect / `SPEC_takeArchDesign` | Active story, stakeholders, ASRs, `architecture_scope` | If `verification_only`, skip product views and update `README_ArchVerifyDesign.md` only; if `product`, evaluate the 5-view-set comparison table and populate the Stakeholder-Concern-View Candidate Matrix (`Depth` + `Packaging` + excluded rationale) | Selected view set and candidate matrix recorded in `README_ArchDesign.md` | Missing stakeholder-to-view mapping or unjustified C4 mandate caught before finalizing |
| 2 | Architect / `SPEC_takeArchDesign` | Selected non-`none` views | Author one 8-element View Packet per selected view inline (or as linked external files when complexity split triggers hold), applying `N/A because ...` / `TBD by <owner/date or milestone>` and linking authoritative DetailDesign/VerifyDesign/StateDesign docs | Complete view packets with unambiguous notation keys and catalogs | Blank sections, missing notation keys, or duplicated DetailDesign specs trigger self-observation loop or review `REVISE` |
| 3 | Architect / `SPEC_takeArchDesign` | Authored view packets | Populate Unified Cross-View Element Correspondence table (+ optional pairwise tables for complex many-to-many relations), `Inter-View Consistency Checks`, and `## Architecture Documentation Roadmap` (and note `README.md` `## SPEC Docs` alignment) | Traceable, navigable architecture document | Unmapped cross-view elements fail consistency check |
| 4 | Reviewer / `SPEC_reviewArchDesign` | `README_ArchDesign.md`, linked view-packet files (if split), `README.md` | Run View-Set Selection, View-Packet & Packaging, Placeholder Discipline, Non-Duplication, Cross-View Correspondence, and Roadmap gates alongside existing CaTDD gates | `PASS` (proceed to `SPEC_takeDetailDesign`) or `REVISE` (`rework_route = SPEC_updateArchDesign`) | Actionable section citation + concrete pass condition; bounded by `max_rework_attempts = 3` |
| 5 | Maintainer / `SPEC_updateArchDesign` | `SPEC_reviewArchDesign` findings | Apply minimal targeted revision to selection rationale, view packets, placeholders, correspondence, links, or roadmap | Updated architecture artifacts | Re-route unconditionally to `SPEC_reviewArchDesign` |
| 6 | Automated Contract Suite | Repository files (and isolated temp copies for negative/drift checks) | Execute `arch_template_view_package_contract.sh` and repo validation scripts (`test_readme_templates.sh`, `test_documentation_contract.sh`, `test_slashcommands_complete.sh`, `check_readme_mirror.sh`, `product_requirements_contract.sh`) | Deterministic `PASS` (`0`) or diagnostic failure (`!= 0`) | Non-zero exit blocks story closure |

## Behavior Scenarios

| Scenario | Given | When | Then | CaTDD Category | Test Seed |
| --- | --- | --- | --- | --- | --- |
| View-set-neutral selection & 5-view-set comparison | `README_ArchDesignTemplate.md` | Inspected for view-selection contract | Outer `## Architecture Views` is view-set-neutral; Stakeholder-Concern-View matrix has depth enum + exclusion rationale; 5-view-set table compares Pros/Cons/Scope with C4 starter | `funcValidTypical` | `verifyArchTemplate_byViewSetSelection_expectNeutralMatrixAndComparison` |
| 8-element view packet & inline/split packaging | `README_ArchDesignTemplate.md` | Inspected for view-packet and packaging rules | All 8 view-packet elements present, inline default + concrete split criteria + master-index rule, Detail/Verify links required instead of duplication | `funcValidTypical` | `verifyArchTemplate_byViewPacketSchema_expectEightElementsAndPackagingRule` |
| Placeholder discipline & unified correspondence | `README_ArchDesignTemplate.md` | Inspected for placeholders and cross-view mapping | Mandates `N/A because ...` and `TBD by <owner/date or milestone>`; defines unified cross-view correspondence table | `funcValidTypical` | `verifyArchTemplate_byPlaceholdersAndCorrespondence_expectExplicitDiscipline` |
| Two-tier documentation roadmap | `README_Template.md` and `README_ArchDesignTemplate.md` | Inspected for reader navigation | `README_Template.md` `## SPEC Docs` adds compact file-level reader/question column without view-packet detail; `README_ArchDesignTemplate.md` owns detailed Architecture Documentation Roadmap | `funcValidTypical` | `verifyRoadmapTemplates_byTwoTierNavigation_expectFileAndViewRouting` |
| Synchronized `SPEC_*ArchDesign` commands & legacy checks | `SPEC_{take,update,review}ArchDesign.md` and `scripts/test_readme_templates.sh` | Inspected for command alignment and preserved headings | All three commands align with templates; all legacy CaTDD sections and skill wirings remain intact | `funcValidTypical` | `verifyArchCommands_byTemplateAlignment_expectSynchronizedContracts` |
| Non-C4 view sets & linked multi-file view packets | `SPEC_{take,update,review}ArchDesign.md` | Evaluated for non-C4 and complex split layouts | Explicitly accept justified non-C4 view sets and linked view-packet files indexed from `README_ArchDesign.md` | `funcValidEdge` | `verifyArchCommands_byNonC4AndSplitPackets_expectAcceptance` |
| `verification_only` scope & optional pairwise tables | `SPEC_{take,review}ArchDesign.md` and `README_ArchDesignTemplate.md` | Evaluated for scope guard and many-to-many correspondence | `verification_only` bypasses product C4/view packets (preserving `product_requirements_contract.sh` compatibility); optional pairwise correspondence tables are explicitly permitted | `funcValidEdge` | `verifyArchContracts_byVerificationOnlyAndPairwiseMapping_expectPreservedBounds` |
| Misuse rejection in `SPEC_reviewArchDesign` | `SPEC_reviewArchDesign.md` | Evaluated for negative review gates | Explicitly requires `REVISE` (`rework_route = SPEC_updateArchDesign`) on unjustified C4, missing notation key/catalog, blank/`TBD` misuse, or duplicated DetailDesign specs | `funcInvalidMisuse` | `verifyReviewArchDesign_byInvalidDraftConditions_expectReviseGates` |
| Fault detection on drift, broken checks, or scope breach | Temporary mutated copies of templates/commands + repo scope check | Contract validator executes against drifted fixtures and live repo | Validator exits non-zero citing drifted surface/missing invariant on mutated fixtures; live repo passes with zero `methodPrompts/` or sibling-issue edits | `funcInvalidFault` | `verifyContractValidator_byTemplateCommandDriftOrScopeBreach_expectObservableFailure` |

## State and Data

| State/Data | Owner | Lifecycle | Invariant |
| --- | --- | --- | --- |
| Template source contracts (`README_ArchDesignTemplate.md`, `README_Template.md`) | `slashCommands/templates/` | Edited once in `SPEC_implProductCodes`, verified read-only by tests | Every legacy heading verified by `scripts/test_readme_templates.sh` MUST remain intact; Markdown link labels MUST pass `scripts/test_documentation_contract.sh`; zero inline HTML tags (`<br>`) |
| Command source contracts (`SPEC_{take,update,review}ArchDesign.md`) | `slashCommands/commands/Px-SpecFlow/` | Edited in lockstep with templates in `SPEC_implProductCodes` | Zero contradiction with `README_ArchDesignTemplate.md` or `README_Template.md`; `verification_only` conflict guard MUST retain `architecture_scope`, `verification_only`, `product`, and `C4` |
| Temporary drift-injection fixtures | `arch_template_view_package_contract.sh` | Created via `mktemp -d` inside test execution, removed via `trap` on exit | Repository working tree MUST remain byte-for-byte unmodified by test execution |

## Constraints Carried from Architecture

Architecture design is confirmed `Skipped / N/A` for this source-only story (Trajectory Row 3). Repository-level constitutional and structural constraints carried directly from [MyCaTDD Project Context](../../.catdd/spec/projectContext.md) and [CaTDD Ubiquitous Language](../../README_UbiLang.md):

| Source Constraint | Detail Constraint | Implementation Impact | Verification Impact |
| --- | --- | --- | --- |
| `projectContext.md` Layer Model (`slashCommands/` vs `methodPrompts/`) | `slashCommands/` MUST NOT redefine CaTDD category semantics or edit `methodPrompts/**` in this story | Keep all edits strictly within `slashCommands/templates/`, `slashCommands/commands/Px-SpecFlow/SPEC_*ArchDesign.md`, `slashCommands/tests/`, and additive assertions in `scripts/test_readme_templates.sh` | Verified by `TP-25` scope-boundary check and `SPEC_reviewProductCodes` |
| `K-SEC-01` / `K-SEC-03` (safe offline test execution) | Contract shell test MUST use `set -eu`, quoted paths, `mktemp -d` cleanup trap, zero network calls, and zero mutations to tracked repository files | Build `arch_template_view_package_contract.sh` strictly read-only against `$REPO_ROOT` with temp copies for drift fault simulation | Verified by `TP-25` self-contract checks |
| `scripts/test_documentation_contract.sh` link hygiene | All Markdown links under `slashCommands/**` MUST omit `.md` in labels, avoid path-as-label, and avoid ambiguous duplicate labels | Audit every new link in `README_ArchDesignTemplate.md`, `README_Template.md`, `SPEC_*ArchDesign.md`, and `slashCommands/tests/*.md` | Verified by running `bash scripts/test_documentation_contract.sh` |
| `slashCommands/tests/product_requirements_contract.sh` TC-008 | `SPEC_takeArchDesign.md` and `SPEC_reviewArchDesign.md` MUST preserve `architecture_scope`, `verification_only`, `product`, and `C4` | Retain `C4` explicitly inside the `verification_only` conflict guard ("without requiring product C4 views or product view packets") | Verified by `TP-17` and running `sh slashCommands/tests/product_requirements_contract.sh` |

## Embedded and Digital Media Detail Points

Embedded software points:

- `N/A because this story refines portable Markdown architecture templates and slash-command specs rather than embedded firmware code`; however, `README_ArchDesignTemplate.md` MUST preserve the existing `Embedded software` architecture points section verbatim-compatible with `scripts/test_readme_templates.sh` AND include `Embedded / Digital-Media Pipeline-Hardware-RTOS` as one of the five candidate view sets (`TP-03`, `TP-14`, `TP-15`).

digital video/audio points:

- `N/A because this story introduces no media runtime pipeline`; however, `README_ArchDesignTemplate.md` MUST preserve the existing `digital video/audio` architecture points section verbatim-compatible with `scripts/test_readme_templates.sh` AND cover digital-media pipeline boundaries in the fifth candidate view set (`TP-03`, `TP-14`).

## Error and Edge Handling

| Condition | Type | Expected Behavior | Diagnostic / Recovery | Test Category |
| --- | --- | --- | --- | --- |
| Project chooses a non-C4 view set (Views & Beyond, Rozanski & Woods, Kruchten 4+1, or Embedded/Digital-Media) | Edge | `SPEC_takeArchDesign` and `SPEC_reviewArchDesign` MUST accept it when stakeholder/concern selection, depth, and excluded-view rationale are present | None (valid path) | `funcValidEdge` |
| Complex system triggers split-file view packets | Edge | `SPEC_{take,update,review}ArchDesign` MUST accept linked external view-packet files when `README_ArchDesign.md` retains master-index links, correspondence, and roadmap, and each linked file has all 8 elements | None (valid path) | `funcValidEdge` |
| `architecture_scope: verification_only` invoked, or complex architecture adds pairwise correspondence tables | Edge | `verification_only` updates/reviews `README_ArchVerifyDesign.md` only without product view packets; pairwise tables MAY supplement the unified correspondence table | None (valid path) | `funcValidEdge` |
| Draft hardcodes C4 without selection, omits notation key/catalog, leaves blank/`TBD` without owner/date, or copies DetailDesign specs | Misuse | `SPEC_reviewArchDesign` MUST return `review_verdict = REVISE` (`rework_route = SPEC_updateArchDesign`) | Cites exact section and pass condition | `funcInvalidMisuse` |
| Template/command drift, broken legacy headings/checks, or edits outside authorized scope | Fault | Contract test and repo validation scripts MUST exit non-zero naming the drifted file, missing contract, or scope breach | Blocks closure until reconciled | `funcInvalidFault` |

## CaTDD Verification Handoff

| Feature Token | Category Token | Suggested Test File | Source Scenario / AC | Notes |
| --- | --- | --- | --- | --- |
| `arch_template_view_package` | `funcValidTypical` | `slashCommands/tests/arch_template_view_package_contract.sh` (`P0 Functional / Typical` section) | `US-261206.214402-AC-Typical-01..05` | `TP-01..TP-14`, `TP-26..TP-27` (16 atomic TPs; single consolidated POSIX shell contract file matching repository `slashCommands/tests/product_requirements_contract.sh` convention) |
| `arch_template_view_package` | `funcValidEdge` | `slashCommands/tests/arch_template_view_package_contract.sh` (`P0 Functional / Edge` section) | `US-261206.214402-AC-Edge-01..02` | `TP-15..TP-18` (4 atomic TPs) |
| `arch_template_view_package` | `funcInvalidMisuse` | `slashCommands/tests/arch_template_view_package_contract.sh` (`P0 Functional / Misuse` section) | `US-261206.214402-AC-Misuse-01` | `TP-19..TP-22` (4 atomic TPs) |
| `arch_template_view_package` | `funcInvalidFault` | `slashCommands/tests/arch_template_view_package_contract.sh` (`P0 Functional / Fault` section) | `US-261206.214402-AC-Fault-01` | `TP-23..TP-25`, `TP-28` (4 atomic TPs) |

Authoritative TP definitions, discovery sweeps, and Discovery Gate report live in [Architecture Template Detail Verification Design](README_ArchTemplateViewPackageDetailVerifyDesign.md).

## Open Questions

- None. All 5 BRAINSTORM clarifications, `REQ-ADV-01..04`, `DD-REV-01` (Option A), `DD-REV-02`, and `DD-ADV-01` are resolved deterministically above.

## Usage Example

Inspect this detail design and verify that every target file in the implementation plan exists before starting test design:

```bash
ls -l \
  slashCommands/templates/README_ArchDesignTemplate.md \
  slashCommands/templates/README_Template.md \
  slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md \
  slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md \
  slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md \
  scripts/test_readme_templates.sh
```

Expected result: all six target source/test files are listed cleanly from the repository root.

## Review Checklist

- Every one of the 9 CaTDD-ACs (`US-261206.214402-AC-*`) maps to an explicit design impact and verification handoff.
- Outcome, outputs, process, scenarios, and inputs are explicit and resolve `REQ-ADV-01..04`.
- All 5 view sets (pros, cons, applicable scope, C4 starter), 8 view-packet elements, inline/split criteria, placeholder syntax, unified/pairwise correspondence, and two-tier roadmap boundaries are unambiguous.
- Backward-compatibility constraints (`scripts/test_readme_templates.sh`, `slashCommands/tests/product_requirements_contract.sh` TC-008, `scripts/test_documentation_contract.sh`, `scripts/test_specflow_take_plan.sh`) are explicitly carried into design and tests.
- No open blocking questions remain before `SPEC_reviewDetailDesign`.

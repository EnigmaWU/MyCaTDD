---
status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-12-06
analysis_mode: BRAINSTORM
analysis_depth: detailed
generated_todo_story:
  - .catdd/spec/todoUS/20261206-refine-arch-template-view-package-UserStory.md
project_story_ledger: README_UserStories.md
related_active_story: .catdd/spec/doingUS/20261206-refine-arch-template-view-package-UserStory.md
related_pending_issues:
  - .catdd/spec/pendingNews/20261206-define-behavior-documentation-temporal-interaction-contract-Issue.md
  - .catdd/spec/pendingNews/20261206-define-view-refinement-descriptive-completeness-Issue.md
  - .catdd/spec/pendingNews/20261206-refine-interface-provided-required-contract-Issue.md
---

# Issue: refine Architecture Design template with view-set and view-package guidance

Imported via `SPEC_importIssue` on 2026-12-06.

- Import mode: `inline`
- Execution mode: `manualMode`

## Source

Developer request:

> so, read the TOC, tell me if our CaTDD MAY learn from this book to refine our
> readmeTemplates or slashCommands or methodPrompts ?

Follow-up request:

> refine archTemplate from "DocSwArch" book

Clarification supplied by the developer:

> C4 SHOULD be one kind of view set for ArchTemplate, right?

Source book:

- `refDocs/pdfs/DocumentingSoftwareArchitectures.pdf`
- Paul Clements, Felix Bachmann, Len Bass, David Garlan, James Ivers, Reed
  Little, Paulo Merson, Robert Nord, and Judith Stafford.
- *Documenting Software Architectures: Views and Beyond*, Second Edition.

The complete table of contents was reviewed. Relevant source areas:

- Seven rules for sound documentation, book pages 36-45.
- Stakeholder-driven view selection, book pages 315-335.
- Architecture view templates, documentation beyond views, and documentation
  packaging, book pages 337-373.
- Reviewing an architecture document for fitness of purpose, book pages 375-396.

## Classification

- Type: `refactor` (research-informed template refinement).
- Area: architecture-document template structure, view selection, view packets,
  notation clarity, cross-view mappings, and documentation review criteria.
- Initial scope: refine `slashCommands/templates/README_ArchDesignTemplate.md`.
  Related command and method-prompt changes may be identified during analysis,
  but this issue does not decide their final implementation shape.

## Observed Behavior

- `README_ArchDesignTemplate.md` already contains strong architecture-design
  surfaces: architecture goals, stakeholders and concerns, bounded contexts,
  ASRs, tactics and tradeoffs, quanta, module boundaries, data flow, ADR-grade
  key decisions, fitness functions, and risks.
- Its `Architecture Views` section fixes C4 Level 1 system context, C4 Level 2
  container, C4 Level 3 component, runtime execution, and deployment as the
  template's view structure.
- The template does not first ask which view set or viewpoints are appropriate
  for the stakeholders and concerns.
- Each diagram currently has no required purpose, audience, notation key,
  element-and-relation catalog, context explanation, variability guide, or
  per-view rationale.
- `Inter-View Consistency Checks` verifies semantic agreement, but there is no
  explicit correspondence table mapping the same element across module,
  runtime, deployment, and other selected views.
- C4 is currently presented as the template's organizing view structure rather
  than as one candidate view set.

## Expected Behavior

Refine the architecture template so that:

1. The outer template structure is view-set-neutral.
2. A stakeholder/concern/view candidate matrix records selected views, required
   depth (`none`, `overview`, `moderate`, or `detailed`), and excluded-view
   rationale.
3. C4 remains a strong candidate and recommended starter view set for suitable
   software-centric systems, but it is not assumed to be the only valid view
   set.
4. Each selected view has a view packet containing:
   - purpose and intended readers;
   - primary presentation;
   - notation key with explicit element and relationship semantics;
   - element and relationship catalog;
   - context;
   - links to interface and behavior design where appropriate;
   - variability guide when variation points exist;
   - rationale.
5. Any omitted view section is marked `N/A because ...`; unknown architecture
   information is marked `TBD by <owner/date or milestone>` rather than left
   blank.
6. Cross-view correspondence identifies how a module, runtime component, and
   deployment/install element relate across selected views.
7. A concise documentation roadmap identifies which readers use which views or
   design documents and what questions those artifacts answer.
8. Interface and behavior details are linked to their authoritative
   DetailDesign or VerifyDesign surfaces when possible instead of duplicated in
   the architecture template.
9. The existing CaTDD traceability, ADR, fitness-function, and review-gate
   constraints remain intact.

## Import Boundary

This import records the issue and source intent only. It does not:

- create a user story or acceptance criteria;
- decide the final view-packet section shape;
- change `README_ArchDesignTemplate.md`;
- change architecture slash commands;
- change CaTDD method prompts.

## Open Clarification

- Should C4 be the recommended default starter view set for ordinary
  software-centric projects, or only one equal candidate in the selection
  matrix?
- Should each selected view packet live inline in `README_ArchDesign.md`, or
  should complex projects use separate architecture-view documents linked from
  the main architecture document?
- Should the documentation roadmap belong in the project-root `README.md`,
  `README_ArchDesign.md`, or both as a short index plus detailed roadmap?
- Should cross-view element correspondence be a standalone table, one mapping
  per view pair, or both when the architecture has multiple views?

## Related Surfaces

- `refDocs/pdfs/DocumentingSoftwareArchitectures.pdf`
- `slashCommands/templates/README_ArchDesignTemplate.md`
- `slashCommands/templates/README_Template.md`
- `slashCommands/templates/README_DetailDesignTemplate.md`
- `slashCommands/templates/README_UbiLangTemplate.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_takeArchDesign.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_updateArchDesign.md`
- `slashCommands/commands/Px-SpecFlow/SPEC_reviewArchDesign.md`
- `methodPrompts/CaTDD_methodPrompt.md`
- `methodPrompts/CaTDD_methodPrompt-categorySemantics.md`
- `methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md`

## Next Recommended Command

`/SPEC_commitPreStoryWorks` (optional pre-story commit checkpoint) or `/SPEC_openUserStory` with `.catdd/spec/todoUS/20261206-refine-arch-template-view-package-UserStory.md`

## Resolved Analysis Decision

All four open clarifications plus scope and method-boundary decisions were resolved interactively in `BRAINSTORM` mode:

1. **Story scope (`Candidate A`)**: Refine `slashCommands/templates/README_ArchDesignTemplate.md`, `slashCommands/templates/README_Template.md`, and the coupled architecture commands (`SPEC_takeArchDesign.md`, `SPEC_updateArchDesign.md`, `SPEC_reviewArchDesign.md`) together with repository template/contract tests so commands do not contradict the refined templates.
2. **C4 & candidate view sets (`1a` + pros/cons/scope)**: Keep the outer architecture template view-set-neutral, recommend C4 as the starter view set for ordinary software-centric systems, and include a five-view-set pros/cons/applicable-scope comparison table covering C4, Views & Beyond (Module / C&C / Allocation), Rozanski & Woods Viewpoints, Kruchten 4+1, and Embedded / Digital-Media Pipeline-Hardware-RTOS.
3. **View-packet packaging (`2a`)**: Place selected view packets inline inside `README_ArchDesign.md` by default, with an explicit complexity-based split rule allowing linked external view-packet files while `README_ArchDesign.md` remains the authoritative index.
4. **Documentation roadmap placement (`3b`)**: Implement a two-tier roadmap — a compact file-level reader/questions-answered index column in `slashCommands/templates/README_Template.md` (`## SPEC Docs`) while keeping `README.md` focused on WHAT/WHY, plus a detailed Architecture Documentation Roadmap in `slashCommands/templates/README_ArchDesignTemplate.md` mapping reader roles and questions to view packets and SPEC docs.
5. **Cross-view element correspondence (`4a`)**: Provide one unified cross-view element correspondence table by default, with optional pairwise mapping tables for complex many-to-many relations.
6. **Out-of-scope boundary**: `methodPrompts/` contains no C4 hardcoding and stays out of scope; sibling `20261206` `DocSwArch` issues (behavior/temporal interaction semantics, view refinement & descriptive completeness, and provided/required interface contracts in `README_DetailDesignTemplate.md`) remain separate pending issues; installer/adapter refresh is deferred.

Registered story identity: `US-catddMaintainer-refineArchTemplateViewPackage` (`US-261206.214402`, `CreatedAt: 2026-12-06T21:44:02+08:00`) in `README_UserStories.md`.

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer (`SPEC_openUserStory`) | Invoked `/SPEC_openUserStory` directly with `.catdd/spec/pendingNews/20261206-refine-arch-template-view-package-Issue.md`. | CodeAgent stopped at Step 1 conflict guard (unanalyzed `pendingNews` issue, no `todoUS` story or Story ID/ACs) and recommended `/SPEC_analyzeIssue`. | Enforced SpecFlow lane discipline; prevented opening an unanalyzed issue. |
| 2 | Developer (`SPEC_analyzeIssue`) -> CodeAgent (Stage 0.1/0.2) | Invoked `/SPEC_analyzeIssue` (default `BRAINSTORM`). CodeAgent inspected `README_ArchDesignTemplate.md`, `README_Template.md`, `SPEC_{take,update,review}ArchDesign.md`, `scripts/test_readme_templates.sh`, `slashCommands/tests/product_requirements_contract.sh`, and `methodPrompts/**`. Proposed Candidate A/B/C/D comparison and asked 5 clarification questions (scope `A`/`B`, C4 `1a`/`1b`, packaging `2a`/`2b`, roadmap `3a`/`3b`, correspondence `4a`/`4b`, plus `methodPrompts/` boundary). | Developer replied: `1) A; 2) 1a, with each view set's 优缺点和适用范围; 3) 2a; 4) what do you mean?; 5) 4a`. | Locked Candidate A (templates + `SPEC_*ArchDesign` commands + tests), `1a` enriched with a view-set pros/cons/applicable-scope comparison table, `2a` (inline + split rule), and `4a` (unified correspondence + optional pairwise). |
| 3 | CodeAgent (Clarification round 2) | Explained the Views-and-Beyond Documentation Roadmap (`3a` `README_ArchDesignTemplate.md` only vs. `3b` compact `README_Template.md` SPEC index + detailed `README_ArchDesignTemplate.md` roadmap), proposed the 5 candidate view sets (`C4`, `Views & Beyond`, `Rozanski & Woods`, `Kruchten 4+1`, `Embedded / Digital-Media`), and asked confirmation to keep `methodPrompts/` out of scope. | Developer asked: `1) what key diff between 3a and 3b`; confirmed `2) yes` (5 view sets) and `3) yes` (`methodPrompts/` out of scope). | Locked the exact 5 candidate view sets and kept `methodPrompts/` strictly out of scope. |
| 4 | CodeAgent (Clarification round 3) | Compared `3a` vs. `3b` across reader entry point, single-source-of-truth/drift risk, alignment with MyCaTDD WHAT/WHY doc split, and story footprint. | Developer replied: `I chose 3b`. | Locked two-tier documentation roadmap (`README_Template.md` file-level reader/question index + `README_ArchDesignTemplate.md` view-packet roadmap). Stage 0.1/0.2 gate passed; generated Ready `todoUS` story `US-catddMaintainer-refineArchTemplateViewPackage` (`US-261206.214402`), updated `README_UserStories.md`, and archived raw issue. |

# Issue: refine `README_UbiLangTemplate.md` from `refDocs` candidates

Imported via `SPEC_importIssue` on 2026-12-20.

- Import mode: `inline`
- Execution mode: `manualMode`
- Resolved `metaspec_root`: `.catdd/spec`

## Source

Developer request (verbatim):

> so, two things now: A) install CaTDD_UbiLang.md for USER accurately use and understanding CaTDD; B) update our README_UbiLangTemplate.md from candidates in refDocs, right ?

Sequencing clarification (verbatim):

> [$spec-import-issue](/Users/enigmawu/.agents/skills/spec-import-issue/SKILL.md)  import B first, then after B analyzed&closed, import A second, that we use new README_UbiLangTempalte.md to update existing README_UbiLangUSER.md for later installion, do you know what I mean?

Related prior discussion:

- The project vocabulary template is `slashCommands/templates/README_UbiLangTemplate.md`, mirrored in the installed workspace at `.catdd/slashCommands/templates/README_UbiLangTemplate.md`.
- `refDocs/` contains DDD, requirements-engineering, standards, and research material that may inform a stronger template.
- The USER-facing CaTDD vocabulary currently lives in `README_UbiLangUSER.md`. Updating that document is intentionally deferred (A) until this template-refinement issue is analyzed, implemented, and closed.

## Classification

- Type: `research` (template refinement informed by repository reference sources).
- Area: project-domain ubiquitous-language and normative-vocabulary template.
- Scope: B only — refine `README_UbiLangTemplate.md` using selected candidates from `refDocs/`.

## Observed Behavior

The current template defines:

- controlled normative vocabulary (`MUST`, `MUST NOT`, `SHOULD`, `MAY`);
- a Core System Concept Model diagram;
- a Project Domain Ubiquitous Language table;
- enumerated domain states and value sets; and
- sync and review rules.

The repository also contains reference material directly relevant to these concerns, including:

- Domain-Driven Design: `refDocs/pdfs/ImplementingDomain-Driven-Design.pdf` and `refDocs/pdfs/LearningDomain-Driven-Design.pdf`;
- Requirements engineering: `refDocs/epubs/Mastering the Requirements Process_ Getting Requirements Right.epub` and `refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md`;
- Requirements standard: `refDocs/iso/ISO IEC IEEE 29148-2018.pdf`;
- EPIC specification-quality synthesis: `refDocs/papers/2610.07534_vs_CaTDD.md`;
- secondary supporting material: `refDocs/papers/2604.23509v3_SeGa_vs_CaTDD.md`, `refDocs/papers/2610.35488v2_FeatureLoop_vs_CaTDD.md`, `refDocs/papers/2610.29996v1_HiddenLens_Detecting_and_Resolving_Hidden_Assumptions_in_Software_Requirements/2610.29996v1_HiddenLens_Detecting_and_Resolving_Hidden_Assumptions_in_Software_Requirements.md`, `refDocs/papers/2602.04210v2_InteractivePRD_vs_CaTDD.md`, `refDocs/pdfs/Specification by Example.pdf`, and `refDocs/pdfs/DocumentingSoftwareArchitectures.pdf`.

## Expected Behavior

Analyze the candidate sources above and refine `README_UbiLangTemplate.md` so a project can maintain a precise, context-aware, reviewable ubiquitous-language contract without duplicating `projectContext.md`.

Candidate refinement dimensions surfaced before import:

- stable term identifiers and term lifecycle/status;
- Bounded Context ownership and cross-context translation;
- agreed definition with source, approver, and provenance;
- acronyms and abbreviations;
- links from terms to invariants, states, contracts, or canonical examples;
- an explicit mapping between CaTDD normative keywords and ISO/requirements wording;
- compact terminology-quality and drift-review checks.

The final set of changes must be decided during `SPEC_analyzeIssue`; this import does not lock the design.

## Import Boundary

This import records the issue only. It does not:

- analyze the issue or create a user story, acceptance criteria, or test cases;
- modify `slashCommands/templates/README_UbiLangTemplate.md` or `.catdd/slashCommands/templates/README_UbiLangTemplate.md`;
- import or modify A (`CaTDD_UbiLang.md`, `README_UbiLangUSER.md`, or installation surfaces);
- change any installer, adapter, or validation script.

## Sequencing

1. Import B (this artifact).
2. Analyze, implement, review, and close B, including updating `README_UbiLangTemplate.md`.
3. Only after B is closed, import A to update the existing `README_UbiLangUSER.md` using the refined template, preparing it for later installation as the USER-facing CaTDD vocabulary.

## Open Clarification

- Which candidate refinements are required in the first revision versus optional follow-up improvements?
- Should the template remain compact (near its current size) while adding only high-value fields, or expand into a fuller terminology-quality contract?
- After refining the source template, should the installed copy `.catdd/slashCommands/templates/README_UbiLangTemplate.md` be synchronized through the repository's normal installer/refresh path?

## Related Surfaces

- `slashCommands/templates/README_UbiLangTemplate.md`
- `.catdd/slashCommands/templates/README_UbiLangTemplate.md`
- `scripts/test_readme_templates.sh`
- `scripts/test_metaspec_workspace.sh`
- `README_UbiLangUSER.md` (deferred to A)
- `README_UbiLangTemplate.md` references in the SpecFlow architecture-design flow (downstream impact to be assessed during analysis)

## Next Recommended Command

`/SPEC_analyzeIssue`

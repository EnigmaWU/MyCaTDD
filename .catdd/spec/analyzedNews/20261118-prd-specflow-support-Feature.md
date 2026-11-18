# Feature: Support Product Requirements (`README_ProductRequirements.md`, `SPEC_importProductRequire`, `SPEC_analyzeProductRequire`) in `Px-SpecFlow`

Imported by `/SPEC_importFeature` and analyzed by `/SPEC_analyzeFeature` on 2026-11-18.

## Metadata

- `status`: `analyzed`
- `input_type`: `feature`
- `imported_by`: `SPEC_importFeature`
- `imported_on`: `2026-11-18`
- `analyzed_by`: `SPEC_analyzeFeature`
- `analyzed_on`: `2026-11-18`
- `analysis_mode`: `BRAINSTORM`
- `execution_mode`: `manualMode`
- `metaspec_root`: `.catdd/spec`
- `target_area`: `slashCommands/`, `README_UbiLang*`, `scripts/`
- `generated_todo_story`: `.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md`
- `project_story_ledger`: `README_UserStories.md`
- `story_id`: `US-specDeveloper-supportProductRequirementsInSpecFlow`
- `story_id_alias`: `US-261118.221254`

## Source Trace

- Source type: multi-turn developer architecture & research session (`2026-11-16` .. `2026-11-18`) backed by 9 PRD+LLM research papers (`refDocs/papers/PRD_with_LLM_vs_CaTDD.md`), 2 practitioner SDD critiques (`refDocs/blogs/`), and Robertson & Robertson's *Mastering the Requirements Process (3e)* (`refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md`).
- Developer prompts preserved verbatim:
  - `"did you see: slashCommands/commands/Px-SpecFlow/SPEC_analyzeIssue.md, and slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"`
  - `"WHAT IF I WANT: SPEC_analyzeProductRequireDocument ?"`
  - `"and what if I want SPEC_importPrdDraft ?"`
  - `"help me search ANY paper or blog about PRD with LLM"`
  - `"yes, help me download and generate \"*_vs_CaTDD\", also remember that \"SPEC_importDraftPRD and SPEC_analyzeDraftPRD\" is just my intuitive name, we SHOULD name it after we have a more width and depth understand and insights of \"CaTDD support PRD\", do you know what I mean?"`
  - `"also help search which book good writing on \"PRD\", I will try to get the digital version of that book"`
  - `"you MAY help me generate existing book of \"{bookName}_vs_CaTDD.md\", right?"`
  - `"\".catdd/metaspec\" is our CaTDD's progress spec, our really SPEC is youWantR+iWhyD+aiHowC, README_UserStories is a kind of youWantR, I wonder we MUST have a \"README_ProductRequire\" to hold PRD, and make UserStories as part or to support PRD, right?"`
  - `"yes, README_ProductRequirements.md is right with SPEC_import/analyzeProductRequire"`

## Classification

- Label: `feature` (`enhancement` to `Px-SpecFlow` pre-story & requirement-oriented SPEC surfaces).
- Lifecycle state: `analyzed` (raw input archived in `.catdd/spec/analyzedNews/`; ready user story generated in `.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md`).
- Stated user value:
  - `.catdd/metaspec` holds temporal workflow progress (`metaspec`), whereas the true living `SPEC` is `youWantR + iWhyD + aiHowC`.
  - Add project-root `README_ProductRequirements.md` (with portable template `README_ProductRequirementsTemplate.md`) as the living macro `youWantR` surface holding the Product Requirements model, with `README_UserStories.md` realizing and supporting it via traceable user-story slices.
  - Add `SPEC_importProductRequire` and `SPEC_analyzeProductRequire` (covering `decompose`, `next_wave`, and `reconcile_delta`) grounded in empirical LLM+PRD research and Volere requirements engineering.

## Refined Intent and Architectural Decisions

Through multi-turn `BRAINSTORM` dialogue backed by 9 PRD+LLM papers (`PRDBench`, `Zero2Repo`, `SeGa`, `Spec-Driven PBT`, `AttackTrees`, `Scalable Interactive Oversight`, `HiddenLens`, `SWE-Clar`, `FeatureLoop`), 2 practitioner SDD critiques (Böckeler, Zaninotto), and Robertson & Robertson's *Mastering the Requirements Process (3e)*, the developer and CodeAgent converged on six structural decisions:

1. **Macro vs. Micro `youWantR` Split (`SPEC = youWantR + iWhyD + aiHowC`)**: `.catdd/metaspec` (`analyzedNews/`) stores temporal intake snapshots and `## Chat History`, whereas project-root `README_ProductRequirements.md` (seeded from `slashCommands/templates/README_ProductRequirementsTemplate.md`) holds the living macro `youWantR` Product Requirements model, and `README_UserStories.md` realizes/supports it through traceable slice-level `US-*` / `CaTDD-AC` entries.
2. **Conditional Macro Surface**: `README_UserStories.md` stays universally mandatory across all SpecCoding repos; `README_ProductRequirements.md` is mandatory when PRD workflows are used (`Horse` / `Elephant` projects) and optional in small `Rabbit` repos that only run `Issue` / `Feature` flows.
3. **Canonical Command Pair**: `SPEC_importProductRequire` (`Linear` CoT, Flash Speed, `import_mode: inline | subagent | auto`, writing `pendingNews/*-ProductRequire.md`) and `SPEC_analyzeProductRequire` (`ReACT + ToT` CoT, High Performance / SOTA).
4. **Full Multi-Wave & Evolution Lifecycle**: `SPEC_analyzeProductRequire` covers all three `prd_operation` modes: `decompose` (initial living `README_ProductRequirements.md` + Wave 1 `todoUS` + `Waiting Room` Waves `2..K`), `next_wave` (Just-in-Time Wave `2..K` materialization using real brownfield state), and `reconcile_delta` (`PRD v1 -> v2` diff preserving existing `StoryIdAlias` / `CreatedAt` mappings).
5. **Research & Volere Anti-Waterfall Guardrails**:
   - 5-module recursive closed-form option-tree `BRAINSTORM` (`+ DontCare / DontKnow`),
   - `100%` Atomic PRD Clause & Fit-Criterion disposition conservation (`Zero2Repo` anti-tail-drop),
   - Cross-story workflow invariants (`Spec-Driven PBT`) + 6-axis unstated NFR sweep (`HiddenLens` $W(R) \setminus E(R)$) + Non-Event / Data-CRUD / Custodial completeness checks (Volere Ch 17),
   - Brown Cow essence separation + Volere `#27 Candidate Solution Ideas` quarantine (keeping premature `HOW` hints out of `todoUS` while passing them to `iWhyD`),
   - Public-entrypoint `SysTesting` / `UserTesting` completion conditions on user-facing slices (`FeatureLoop` 75.3% helper-gap fix).
6. **SpecFlow Governance**: Execute this `MyCaTDD` capability through `Px-SpecFlow` starting from this queued `todoUS` story (`US-specDeveloper-supportProductRequirementsInSpecFlow` / `US-261118.221254`).

## Chat History (`chatHistory`)

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer | Asked `"did you see: slashCommands/commands/Px-SpecFlow/SPEC_analyzeIssue.md, and slashCommands/commands/Px-SpecFlow/SPEC_analyzeFeature.md"`. | Inspected both commands and summarized their CoT patterns (`ReACT + ToT` vs. `ReACT`), `BRAINSTORM`/`AUTONOMOUS` modes, and 9–11 step SKILL pipelines. | Established the baseline `Px-SpecFlow` intake/analysis contracts. |
| 2 | Developer | Asked `"WHAT IF I WANT: SPEC_analyzeProductRequireDocument ?"` and `"and what if I want SPEC_importPrdDraft ?"`. | Mapped the pre-story gap in `Px-SpecFlow` (`Issue` 1->1 repair, `Feature` 1->1 value, `UserStory` 1->N verbatim structured copy — none handles multi-capability PRD decomposition) and surfaced naming, wave-slicing, and side-effect questions. | Identified the need for a dedicated PRD intake + decomposition pair in `Px-SpecFlow` Part 1. |
| 3 | Developer | Asked `"help me search ANY paper or blog about PRD with LLM"` and `"yes, help me download and generate \"*_vs_CaTDD\", also remember that \"SPEC_importDraftPRD and SPEC_analyzeDraftPRD\" is just my intuitive name, we SHOULD name it after we have a more width and depth understand and insights of \"CaTDD support PRD\", do you know what I mean?"`. | Downloaded & analyzed 9 arXiv papers (`PRDBench`, `Zero2Repo`, `SeGa`, `Spec-Driven PBT`, `AttackTrees`, `Scalable Interactive Oversight`, `HiddenLens`, `SWE-Clar`, `FeatureLoop`) + 2 practitioner SDD critiques (Böckeler, Zaninotto) and generated 5 bilingual `*_vs_CaTDD` studies including `PRD_with_LLM_vs_CaTDD.md`. | Grounded PRD support in width (`W1..W5` scenarios) and depth (tail-rule conservation, wave-gated slicing, recursive option-tree `BRAINSTORM`, 6-axis hidden NFRs, public-entrypoint verification), and showed why `Draft` belongs in `prd_maturity` rather than the command name. |
| 4 | Developer | Asked `"also help search which book good writing on \"PRD\", I will try to get the digital version of that book"` and `"you MAY help me generate existing book of \"{bookName}_vs_CaTDD.md\", right?"` after adding *Mastering the Requirements Process (3e)*. | Recommended top PRD/RE books (*Shape Up*, *Mastering the Requirements Process*, *The PRFAQ Framework*, *Discover to Deliver*) and generated bilingual `Mastering-the-Requirements-Process-3e_vs_CaTDD.md` + `_ZH.md` from the Volere 3e EPUB. | Added Volere's `Requirements Knowledge Model`, `Event -> BUC -> Brown Cow Essence -> PUC`, Non-Event/CRUD/Custodial completeness probes, `Sat/Dissat` scoring, `#26 Waiting Room`, `#27 Ideas for Solutions` quarantine, and `Rabbit/Horse/Elephant` proportionality. |
| 5 | Developer | Stated `"\".catdd/metaspec\" is our CaTDD's progress spec, our really SPEC is youWantR+iWhyD+aiHowC, README_UserStories is a kind of youWantR, I wonder we MUST have a \"README_ProductRequire\" to hold PRD, and make UserStories as part or to support PRD, right?"`. | Validated the architectural symmetry (`README_ProductRequirements` = macro `youWantR` alongside `README_ArchDesign` = macro `iWhyD`; `README_UserStories` = micro slice ledger supporting/realizing the living PRD; `analyzedNews/` = temporal intake archive) and asked to confirm `README_ProductRequire.md` vs. `README_ProductRequirements.md`. | Elevated the living PRD from a `metaspec` archive file into a first-class project-root `youWantR` SPEC surface (`README_ProductRequirements.md`) supported by `README_UserStories.md`. |
| 6 | Developer | Confirmed `"yes, README_ProductRequirements.md is right with SPEC_import/analyzeProductRequire"`. | Locked canonical artifact `README_ProductRequirements.md` (`README_ProductRequirementsTemplate.md`) and symmetric 2-command pair `SPEC_importProductRequire` + `SPEC_analyzeProductRequire`. | Settled naming and 2-command topology (`AC-Typical-01..04`). |
| 7 | CodeAgent (`BRAINSTORM` Q1 & Q2 via `askQuestions`) | Asked (Q1) whether to implement directly now, run via a `Px-SpecFlow` story in `.catdd/spec/` first, or hold; and (Q2) whether `SPEC_analyzeProductRequire` should cover full lifecycle (`decompose + next_wave + reconcile_delta`) or `decompose` only. | Developer selected: (Q1) `Run via SpecFlow story first` and (Q2) `Full lifecycle (decompose + next_wave + delta)`. | Queued `US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`) in `.catdd/spec/todoUS/` + `README_UserStories.md` with full `decompose`, `next_wave`, and `reconcile_delta` scope (`AC-Typical-02`, `AC-Typical-03`). |

## Next Recommended Command

`/SPEC_commitPreStoryWorks` (optional pre-story intake/analysis commit checkpoint per `Px-SpecFlow.md`) or `/SPEC_openUserStory` on `.catdd/spec/todoUS/20261118-prd-specflow-support-UserStory.md`.

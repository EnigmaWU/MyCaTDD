# Synchronize the five-chapter CaTDD in Action book across Markdown and PDF outputs

status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-11-29
analysis_mode: BRAINSTORM
analysis_depth: detailed
generated_todo_story:
  - `.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md`
project_story_ledger: `README_UserStories.md`
related_active_story: none

> **Classification:** issue
> **Status:** analyzed
> **Imported On:** 2026-11-29
> **Import Mode:** inline (fallback after delegated importer returned no artifact)
> **Source:** Developer conversation and current repository artifacts
> **Next Command:** `SPEC_openUserStory`

Imported via `SPEC_importIssue` on 2026-11-29. Analyzed via `SPEC_analyzeIssue` on 2026-11-29.

## Source Request

```text
shall do the updating in VibeCoding mode or import a new issue in SpecCoding mode ?
```

The developer chose SpecCoding issue intake and confirmed:

```text
yes, I removed "asyncCodeAgent" before, don't include it now, until I complete
the specCodeAgentCLI, do you know what I mean?
```

The developer confirmed the interpretation:

```text
yes
```

When asked whether to split Markdown synchronization from renderer recovery, the
developer clarified:

```text
just generate PDF from markdown
```

The intended sequence is:

```text
devBooks/Action
-> devBooks/ActionZH
-> CaTDD_in_Action.pdf
-> CaTDD_in_Action_ZH.pdf
```

## Current Repository Evidence

English Markdown set:

- `devBooks/Action/01_defineConcepts.md`
- `devBooks/Action/02_chatVibeCoding.md`
- `devBooks/Action/03_callSlashCommands.md`
- `devBooks/Action/04_applyClassicSWE.md`
- `devBooks/Action/05_beyondXyzSpec.md`

Chinese Markdown set:

- `devBooks/ActionZH/01_defineConcepts.md`
- `devBooks/ActionZH/02_chatVibeCoding.md`
- `devBooks/ActionZH/03_callSlashCommands.md`
- `devBooks/ActionZH/04_asyncCodeAgent.md`
- `devBooks/ActionZH/05_applyClassicSWE.md`
- `devBooks/ActionZH/06_beyondXyzSpec.md`

PDF artifacts:

- `devBooks/CaTDD_in_Action.pdf`
- `devBooks/CaTDD_in_Action_ZH.pdf`

Both PDFs report creation date `2026-09-10` and retain six chapters including
`asyncCodeAgent`. The current English Markdown source has five chapters.

No historical renderer script was found in the current tree or Git history.
Available local dependencies include Python `markdown 3.10.2` and
`reportlab 5.0.1`.

## Observed Behavior

The bilingual book sources and generated PDFs are structurally inconsistent:

1. English Markdown intentionally omits `asyncCodeAgent` and contains five
   chapters.
2. Chinese Markdown still contains `asyncCodeAgent` and six chapters.
3. The later Chinese chapters retain numbering based on the six-chapter set.
4. Both PDFs still contain the obsolete six-chapter structure.
5. The generated PDFs are stale relative to the current Markdown sources.
6. The historical custom renderer is unavailable.

## Expected Behavior

The current book must represent five chapters in both languages:

1. `01_defineConcepts`
2. `02_chatVibeCoding`
3. `03_callSlashCommands`
4. `04_applyClassicSWE`
5. `05_beyondXyzSpec`

The English source is canonical. Update `devBooks/Action` first, then synchronize
`devBooks/ActionZH` from the finalized English content.

Do not include `asyncCodeAgent` in the active book. The developer intentionally
removed it and wants no active chapter or placeholder until
`specCodeAgentCLI` is complete. Preserve the removed draft only in Git history.

Remove `devBooks/ActionZH/04_asyncCodeAgent.md` from the active Chinese book and
renumber:

- `applyClassicSWE` becomes chapter 04.
- `beyondXyzSpec` becomes chapter 05.

After both Markdown sets are finalized, generate PDFs directly from Markdown:

1. `devBooks/Action` -> `devBooks/CaTDD_in_Action.pdf`
2. `devBooks/ActionZH` -> `devBooks/CaTDD_in_Action_ZH.pdf`

No custom-renderer recovery is required.

## Scope

- `devBooks/Action/*.md`
- `devBooks/ActionZH/*.md`
- `devBooks/CaTDD_in_Action.pdf`
- `devBooks/CaTDD_in_Action_ZH.pdf`
- Renderer or verification tooling required only to generate and inspect those PDFs

## Non-Goals

- Adding `asyncCodeAgent` or `specCodeAgentCLI` architecture before completion
- Reconstructing or recovering the historical custom renderer
- Restoring the stale `ActionZH/04_asyncCodeAgent.md` draft
- Adding an active-book placeholder chapter
- Modifying CaTDD method or slash-command sources
- Changing `.gitignore`, `introWeb/`, or `playKata/`

## Validation Expectations

- English and Chinese chapter filenames, order, and count match.
- Both languages contain exactly the confirmed five chapters.
- Chapter numbering is contiguous in both languages.
- Heading hierarchy, links, code examples, commands, and identifiers remain
  aligned where a direct translation exists.
- No active source or PDF content introduces `asyncCodeAgent` or unfinished
  `specCodeAgentCLI` material.
- Both PDFs are generated from their finalized Markdown source.
- PDF validation covers chapter structure, pagination, searchable text, links,
  code blocks, missing glyphs, and readable Chinese text.

## Analysis Decisions

| Candidate | Interpretation | Decision |
| --- | --- | --- |
| A | One end-to-end story for bilingual Markdown synchronization and PDF generation | Selected |
| B | Separate renderer-recovery story followed by PDF generation | Rejected by developer: generate directly from Markdown |
| C | Update Markdown only and defer PDFs | Rejected: both generated artifacts are in scope |

The story remains one publication workflow because both PDFs depend on the same
Markdown parity decisions.

### Post-Analysis Source Refinement

The developer refined the content authority after story analysis:

- `devBooks/Action` chapters 01–03 MUST source from the latest `methodPrompts`
  and `slashCommands` contracts.
- `devBooks/Action` chapter 04 `ClassicSWE` covers concepts and methods established
  before 2023 whose reasoning does not depend on LLM or Agent concepts/methods
  and SHOULD use the complete relevant classical PDF collection under
  `refDocs/pdfs/`.
- `devBooks/Action` chapter 05 `beyondXyzSpec` covers the post-LLM/agent-era
  landscape, including Spec-Driven Development and AI-native/Agentic SWE, and
  SHOULD use current `refDocs/` records.
- “Before 2023” is a useful shorthand for the chapter 04 boundary, not a strict
  publication-date rule.
- `devBooks/ActionZH` is a translation of the finalized English source in
  accurate, idiomatic Chinese; it does not need an independent research pass.

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer | Asked whether to use VibeCoding or a new SpecCoding issue | Chose SpecCoding issue intake | Created lifecycle-tracked documentation story |
| 2 | Developer | Confirmed that `asyncCodeAgent` was intentionally removed | Exclude it until `specCodeAgentCLI` is complete | Removed from active-book scope |
| 3 | Developer | Confirmed the five-chapter interpretation | English first, Chinese second, then PDFs | Fixed chapter order and workflow sequence |
| 4 | CodeAgent | Identified that the historical renderer is absent and proposed splitting Markdown from renderer recovery | Developer responded: “just generate PDF from markdown” | Kept one story and selected direct Markdown-to-PDF generation |
| 5 | CodeAgent | Clarified translation parity | Recorded structural and semantic parity with natural wording differences | Avoided an open question and preserved testability |
| 6 | Developer | Specified chapter source authority | Chapters 01–03 MUST use latest `methodPrompts`/`slashCommands`; chapters 04–05 SHOULD use `refDocs`; Chinese is an accurate idiomatic translation of final English | Added Source Authority rules and `AC-Typical-05` |
| 7 | Developer | Clarified the chapter 04/05 conceptual boundary | Chapter 04 is pre-LLM/Agent Classical SWE, including `BDD-in-Action`; chapter 05 is the post-LLM/AI-native/Agentic SWE landscape | Split chapter 04 and 05 reference sets and added explicit boundary criteria |
| 8 | Developer | Asked whether ClassicSWE means concepts/methods before 2023 without LLM/Agent methods | Confirmed that definition and requested more Chapter 04 PDF references | Added all relevant classical `refDocs/pdfs/` records and clarified the 2023 conceptual boundary |

## Next Recommended Command

`/SPEC_openUserStory`

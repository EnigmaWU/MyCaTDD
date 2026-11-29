# MyCaTDD Action Book Detail Design

This document defines the detailed implementation design for the active
`CaTDD in Action` bilingual publication story. Architecture design is not
instantiated because the story changes documentation sources, derived PDF
artifacts, and local verification tooling without changing a runtime module
boundary, service topology, deployment model, or architecture quality scenario.

## Story Context

- Story: `US-catddMaintainer-syncBilingualActionBookAndPdfs`
- StoryIdAlias: `US-261129.110338`
- Active story:
  [.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md](../.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md)
- Task plan:
  [.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory-Tasks.md](../.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory-Tasks.md)
- Analyzed source:
  [.catdd/spec/analyzedNews/20261129-sync-action-books-five-chapter-current-catdd-Issue.md](../.catdd/spec/analyzedNews/20261129-sync-action-books-five-chapter-current-catdd-Issue.md)
- Requirements ledger: [README_UserStories.md](../README_UserStories.md)
- Verification design: [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md)
- Verification routing index: [README_VerifyDesign.md](../README_VerifyDesign.md)

## Requirements

| Requirement | Source | Detailed constraint |
| --- | --- | --- |
| Five English chapters in fixed order | `US-261129.110338-AC-Typical-01`, `AC-Typical-05` | `devBooks/Action` contains exactly `01_defineConcepts.md` through `05_beyondXyzSpec.md`; no additional active chapter is accepted. |
| Chapters 01–03 use current CaTDD sources | `AC-Typical-01`, `RULE-01`, `EX-01` | Technical claims must be reconciled against the repository-root `methodPrompts/` and `slashCommands/` trees. Every mentioned `TEST_*`, `SPEC_*`, or `HARNESS_*` command must resolve to a current portable command contract or be explicitly explained as a non-command template/token. The installed `.catdd/` copies may be checked for mirror consistency but are not the book's source authority. |
| Chapters 04–05 use the correct reference eras | `AC-Typical-05`, `RULE-02`, `RULE-10` | Chapter 04 represents pre-2023 methods that do not depend on LLM or Agent concepts. Chapter 05 represents post-LLM Spec-Driven Development and AI-native/Agentic SWE. |
| Chinese edition is derived from final English | `AC-Typical-02`, `AC-Edge-01`, `RULE-03`, `RULE-05` | `devBooks/ActionZH` has the same five filenames and order. Chinese is translated from final English and does not independently research method or reference sources. |
| Remove inactive async material | `AC-Typical-02`, `AC-Misuse-01`, `RULE-06` | `04_asyncCodeAgent.md` is removed from the active Chinese edition. The former `05_applyClassicSWE.md` becomes chapter 04, and the former `06_beyondXyzSpec.md` becomes chapter 05. |
| PDFs are Markdown-derived | `AC-Typical-03`, `AC-Misuse-02`, `RULE-04`, `RULE-07` | `CaTDD_in_Action.pdf` is generated only from English Markdown and `CaTDD_in_Action_ZH.pdf` only from Chinese Markdown. A PDF is never used as a translation or rendering input. |
| PDF output remains usable | `AC-Typical-03`, `AC-Typical-04` | Both PDFs expose searchable text, five chapter sections, code blocks, usable pagination, and embedded CJK glyphs. Link syntax is preserved as visible text and clickable annotations when source links exist. |
| Existing accepted PDFs survive failure | `AC-Fault-01`, `RULE-08` | Rendering and validation happen in a temporary staging directory. Accepted PDFs are not replaced until both staged outputs pass. A failed two-file commit restores the prior pair. |
| Invalid sources block replacement | `AC-Fault-02`, `RULE-09` | Missing, extra, misnumbered, non-contiguous, or forbidden chapter content produces a diagnostic naming the failure and exits before output commit. |

## Outcome to Implementation Model

| Layer | Detail design answer |
| --- | --- |
| Outcome | A reader can open either PDF and receive the same current five-chapter CaTDD narrative in English or idiomatic Chinese, with no stale async/CLI chapter. |
| Outputs | Five English Markdown chapters, five Chinese Markdown chapters, two validated PDFs, a deterministic validation report, and PDF metadata containing the corresponding Markdown source-bundle digest. |
| Process | Validate chapter sets and content boundaries; finalize English; translate English into Chinese; validate bilingual structure; render both editions to staging; inspect staged PDFs; commit both outputs through a rollback-capable replacement. |
| Scenarios | Normal five-chapter publication, valid Chinese prose adaptation, premature async content, mismatched source sets, missing renderer/font, failed render, and failed second-file replacement. |
| Inputs | Chapter Markdown files, current method/command contracts, curated `refDocs` records, local `markdown`/`reportlab`/`pypdf` support, an available CJK font, and the prior accepted PDFs when present. |

## Design Decisions

### Canonical Language and Chapter Order

1. English under `devBooks/Action` is the only content authority.
2. Chinese under `devBooks/ActionZH` is a translation of the finalized English.
3. The active chapter sequence is:
   - `01_defineConcepts.md`
   - `02_chatVibeCoding.md`
   - `03_callSlashCommands.md`
   - `04_applyClassicSWE.md`
   - `05_beyondXyzSpec.md`
4. Any extra `*.md` file in either active book directory is a structure failure.
5. `04_asyncCodeAgent.md` is preserved only through Git history and is not an
   active source.

### Source Review

Chapters 01–03 are edited against the checked-out repository-root sources:

- `methodPrompts/README.md`
- `methodPrompts/CaTDD_methodPrompt.md`
- `methodPrompts/CaTDD_methodPrompt-*.md`
- `slashCommands/README_UserGuide.md`
- `slashCommands/TEST_slashCommandTemplate.md`
- `slashCommands/flows/Px-SpecFlow.md`
- `slashCommands/commands/` and the current command catalog

The installed `.catdd/methodPrompts/` and `.catdd/slashCommands/` trees are
treated as generated or installed mirrors. They are checked only as a secondary
consistency signal and do not override newer repository-root sources.

Chapters 04–05 use the source sets named by the active story. All 14 relevant
classical PDFs under `refDocs/pdfs/` and all 19 modern Chapter 05 references are
reviewed. Citation is claim-driven: a relevant source is cited where it supports
the text, but a citation quota is not imposed. The 2023 publication date of
`BDD-in-Action` does not disqualify it from Chapter 04 because its subject is
classical BDD rather than an LLM/Agent method.

### Markdown-to-PDF Pipeline

The planned implementation surface is `scripts/renderActionBooks.py`. It is a
small local publication tool, not a reconstruction of the historical renderer.
Its callable seams support direct tests without invoking the CLI:

```text
load_chapter_set(language_root, expected_names) -> ChapterBundle
compute_source_digest(chapter_bundle) -> sha256_hex
validate_source_bundle(chapter_bundle) -> ValidationReport
render_markdown_bundle(chapter_bundle, staged_pdf, font_profile) -> RenderReport
inspect_pdf(staged_pdf, chapter_bundle, language) -> PdfReport
commit_pdf_pair(staged_pair, accepted_pair, replace=os.replace) -> None
```

The CLI exposes:

```text
python3 scripts/renderActionBooks.py --check
python3 scripts/renderActionBooks.py --render
python3 scripts/renderActionBooks.py --verify
```

- `--check` validates both Markdown sets and writes nothing.
- `--render` validates, renders both editions to a temporary directory, inspects
  both staged PDFs, and commits the validated pair.
- `--verify` recomputes each source digest and validates both accepted PDFs
  without rendering or replacing files.

The script accepts only Markdown chapter files as book input. Supplying a PDF as
a chapter source is rejected explicitly.

### Rendering Contract

- Parse each chapter independently with Python `markdown` using fenced-code,
  table, sane-list, and attribute-list support.
- Convert supported HTML blocks to ReportLab Platypus flowables while retaining
  a predictable A4 document frame.
- Render headings with a stable hierarchy, preserve fenced code as monospaced
  searchable text, preserve tables as ReportLab tables or readable preformatted
  blocks when a table exceeds available width, and render visible link labels.
- Use embedded `STHeiti Medium.ttc` for Chinese and a matching embedded Unicode
  fallback such as `Arial Unicode.ttf` when the preferred CJK font is absent.
  Font selection occurs before rendering; absence of all usable CJK fonts is a
  render prerequisite failure.
- Pagination uses an A4 page size, repeatable header/footer treatment, and keeps
  code blocks from silently clipping.
- PDF metadata identifies title, author, subject, generation tool, language, and
  source digest. The digest is computed from sorted relative chapter paths and
  exact file bytes, enabling `--verify` to detect stale or unrelated PDFs.

### Two-File Publication Transaction

There is no portable filesystem operation that replaces two independent paths
in one syscall. The design therefore treats the pair as a recoverable logical
transaction:

1. Render `CaTDD_in_Action.pdf` and `CaTDD_in_Action_ZH.pdf` into the same
   temporary staging directory.
2. Validate both staged PDFs. No accepted output is touched on a staging or
   validation failure.
3. Back up both existing accepted PDFs in the temporary transaction directory.
4. Replace the English output, then the Chinese output.
5. If either replacement fails, restore both accepted paths from the backups and
   report the failing path.
6. Remove the staging directory after success or complete rollback.

Tests inject a failure on the second replacement and require both original PDFs
to remain byte-identical to their pre-call values.

### Safety Boundaries

- No network access is required.
- No book is generated from another PDF.
- No partial staged PDF replaces an accepted artifact.
- No unrelated repository path is modified by the publication command.
- Generated temporary files stay inside a task-created temporary directory.

## CaTDD-AC Traceability

| AC ID | From evidence | Counter reference | Design impact |
| --- | --- | --- | --- |
| `US-261129.110338-AC-Typical-01` | `EX-01`, `RULE-01` | Six chapters or stale current-method claims | Exact English chapter loader plus command-reference resolution in Chapter 03 |
| `US-261129.110338-AC-Typical-02` | `EX-02`, `RULE-03`, `RULE-05` | Six Chinese chapters or async retained | Exact Chinese chapter transition and structural parity validation |
| `US-261129.110338-AC-Typical-03` | `EX-03`, `EX-04`, `RULE-04` | PDF-as-source, copied old PDF, truncated render | Markdown-only renderer, staging, PDF inspection, source-digest metadata |
| `US-261129.110338-AC-Typical-04` | `EX-02`, `EX-04`, `RULE-05` | Missing section, changed order, divergent instruction | Bilingual chapter/heading/code/link structural comparison plus editorial walkthrough |
| `US-261129.110338-AC-Typical-05` | `EX-05`, `EX-06`, `RULE-02`, `RULE-10` | LLM/Agent material treated as ClassicalSWE | Era/source review constraints and editorial acceptance |
| `US-261129.110338-AC-Edge-01` | `EX-02`, `RULE-03`, `RULE-05` | Structurally divergent or unreadable literal translation | Natural prose allowed; machine checks protect structure, commands, code, and links |
| `US-261129.110338-AC-Misuse-01` | `CEX-01`, `RULE-06` | Reintroduced async chapter or unfinished CLI text | Forbidden-term and active-file checks run before rendering |
| `US-261129.110338-AC-Misuse-02` | `CEX-01`, `RULE-04`, `RULE-07` | Publishing old PDFs or deriving Markdown from PDF | Source digest rejection and PDF-input rejection |
| `US-261129.110338-AC-Fault-01` | `CEX-03`, `RULE-08` | Partial output replacing stale accepted PDF | Staging, validation-before-commit, backup, rollback, cleanup |
| `US-261129.110338-AC-Fault-02` | `CEX-02`, `RULE-09` | Rendering a missing or mismatched five-chapter set | Named source-gate diagnostic and fail-before-render behavior |

## Interface Design

| Interface | Caller / owner | Input | Output | Error behavior | Compatibility note |
| --- | --- | --- | --- | --- | --- |
| `load_chapter_set` | Renderer and verifier | Language root and exact ordered names | Chapter bundle in memory | Raises a source diagnostic for missing, extra, unreadable, or misnamed files | Relative ordering is fixed |
| `validate_source_bundle` | CLI and tests | Chapter bundle | Validation report | Nonzero CLI result with specific offending path/rule | Read-only; no render side effect |
| `compute_source_digest` | Renderer, verifier, tests | Chapter bundle | Lowercase SHA-256 | Raises if any chapter is unreadable | Includes paths and exact bytes |
| `render_markdown_bundle` | CLI | Valid bundle, language, staging path | Staged PDF and render report | Removes failed staged output and reports renderer/font failure | Uses local `markdown` + `reportlab` |
| `inspect_pdf` | CLI and tests | Staged/accepted PDF, bundle, language | PDF report | Rejects missing text, digest mismatch, missing chapter markers, missing fonts, or unusable pages | Read-only inspection |
| `commit_pdf_pair` | CLI | Two staged PDFs and two accepted destinations | No value on success | Rolls back both accepted paths and leaves diagnostics | Logical transaction with backup/restore |

## Input and Output Dictionary

| Element | Type / format | Required | Allowed values / limits | Owner | Validation |
| --- | --- | --- | --- | --- | --- |
| English chapter set | Ordered Markdown files | yes | Exactly the five fixed basenames | `devBooks/Action` | Exact filename set and non-empty readable files |
| Chinese chapter set | Ordered Markdown files | yes | Exactly the five fixed basenames after rename/removal | `devBooks/ActionZH` | Exact filename set and structural compatibility |
| Source bundle digest | 64-character lowercase hex | yes | SHA-256 over path and bytes | Renderer | Recomputed by verifier |
| Renderer prerequisites | Python modules | yes | `markdown`, `reportlab`, `bs4`, `pypdf`; local-only | Publication tool | Import and capability check before rendering |
| CJK font | Filesystem font path | yes for Chinese | STHeiti Medium TTC preferred; Arial Unicode TTF fallback | Renderer | Font loads successfully and embedded font is present |
| Staged PDF | PDF binary | yes | Inside temporary staging directory | Renderer | `pdfinfo`/pypdf page count and non-encrypted status; text and metadata checks |
| Accepted PDFs | PDF binaries | yes at publication completion | Fixed two destinations only | Publication transaction | Source digest, structure, text, font, and visual inspection |
| Diagnostic | UTF-8 text / stderr | on failure | Names phase, language, and offending path/chapter | Renderer | Nonzero exit and accepted outputs unchanged |

## Behavior Design

| Step | Actor / component | Input | Action | Output / state change | Failure handling |
| --- | --- | --- | --- | --- | --- |
| 1 | Source loader | English directory | Resolve exact five chapters and reject extras | English bundle | Stop with exact unexpected/missing basenames |
| 2 | Source loader | Chinese directory | Resolve exact five chapters after requested rename set | Chinese bundle | Stop; never infer the missing rename |
| 3 | Source validator | Both bundles | Check numbering, non-empty content, forbidden active material, command references, and structural metrics | Validation report | Stop before render |
| 4 | Renderer | English bundle | Render to staged English PDF with source digest metadata | Staged English PDF | Delete failed staging; preserve accepted PDFs |
| 5 | Renderer | Chinese bundle | Render with embedded CJK font to staged Chinese PDF | Staged Chinese PDF | Delete failed staging; preserve accepted PDFs |
| 6 | PDF inspector | Both staged PDFs | Parse PDF, verify metadata/digest, page count, chapter markers, text extraction, fonts, code blocks, and links | Inspection report | Stop commit and remove staging |
| 7 | Publisher | Two valid staged files | Back up accepted pair, replace both, and clean up | New accepted PDF pair | Restore both prior files on replace failure |
| 8 | Verifier | Accepted pair and current Markdown | Recompute digest and repeat inspection | `PASS`/`FAIL` report | `FAIL` identifies stale or invalid edition |

## Behavior Scenarios

| Scenario | Given | When | Then | CaTDD category | Test seed |
| --- | --- | --- | --- | --- | --- |
| Normal publication | Both five-chapter sets are valid and tools/fonts are available | Render is requested | Both fresh PDFs pass inspection and replace the old pair | `funcValidTypical` | `verifyPDF_byFinalMarkdown_expectMatchingSourceDigest` |
| Valid Chinese adaptation | English sections and technical tokens are final | Chinese wording is naturally adapted | Chinese structure, commands, code, links, and chapter order remain aligned | `funcValidEdge` | `verifyChineseProse_byIdiomaticAdaptation_expectNoStructuralDrift` |
| Premature async material | An async chapter or unfinished CLI phrase is active | Validation runs | Validation rejects it and PDF commit does not occur | `funcInvalidMisuse` | `verifyActiveEditions_byForbiddenTerms_expectNoAsyncOrCLIChapter` |
| Stale PDF | Accepted PDF digest differs from current Markdown digest | Verification runs | PDF is reported stale and cannot be published as current | `funcInvalidMisuse` | `verifyPublication_byStalePDF_expectRejectionAndFreshRender` |
| Renderer failure | Prior accepted PDFs exist and renderer/font fails | Render is requested | Prior PDFs remain byte-identical and staging is cleaned/quarantined | `funcInvalidFault` | `verifyRenderFailure_byInjectedFault_expectAcceptedPDFsPreserved` |
| Second-file replacement failure | Both staged PDFs pass but second replacement fails | Transaction commit runs | Both prior PDFs are restored | `funcInvalidFault` | `verifyOutputCommit_bySecondReplacementFailure_expectBothPriorPDFsRestored` |
| Chapter mismatch | One language has a missing, extra, or misnumbered chapter | Source validation runs | Diagnostic names the offending files and rendering does not start | `funcInvalidFault` | `verifySourceGate_byChapterMismatch_expectNamedBlockingDiagnostic` |

## State and Data

| State / data | Owner | Lifecycle | Invariant |
| --- | --- | --- | --- |
| Active English set | `devBooks/Action` | Edited during product implementation | Exactly five ordered `.md` files |
| Active Chinese set | `devBooks/ActionZH` | Renamed after English finalization | Exactly five ordered `.md` files matching English names |
| Staged PDF pair | Renderer temporary directory | Create -> inspect -> commit/delete | Never accepted until both files pass inspection |
| Accepted PDF pair | `devBooks/` | Replaced only by successful transaction | Each PDF metadata digest matches its current Markdown bundle |
| Transaction backup | Temporary directory | Create before replacement -> delete on success/rollback | Survives until both destination replacements complete |

## Constraints Carried from Architecture

| Source ASR / decision | Detail constraint | Implementation impact | Verification impact |
| --- | --- | --- | --- |
| Architecture design skipped | No new runtime topology or module boundary | Publication tool remains a local script with callable seams | Tests use real local filesystem and no service doubles |
| `K-SEC-03` | Mutative publication is explicit and scoped | `--check`/`--verify` are read-only; only `--render` writes the two PDFs and temp files | Tests assert unrelated paths remain unchanged |
| `K-SEC-04` | Verification uses concrete output evidence | Digest, extracted text, font list, annotations, page count, and byte comparison are asserted | No success claim based only on renderer exit code |

## Error and Edge Handling

| Condition | Type | Expected behavior | Diagnostic / recovery | Test category |
| --- | --- | --- | --- | --- |
| Natural Chinese prose is shorter or longer than English | Edge | Accept when chapter, section, code, command, and link obligations align | Report structural counts; human review verifies semantics | `funcValidEdge` |
| No source links are present | Edge | Render no link annotations and do not invent links | PDF report says zero source links | `funcValidEdge` |
| Legacy sixth chapter remains | Misuse | Reject active source set | Name `04_asyncCodeAgent.md` or extra chapter | `funcInvalidMisuse` |
| PDF passed as source | Misuse | Reject the input type | Report supported source types as Markdown chapter files only | `funcInvalidMisuse` |
| Renderer module or CJK font unavailable | Fault | Do not touch accepted PDFs | Name missing prerequisite and clean staging | `funcInvalidFault` |
| Text extraction or font inspection fails | Fault | Do not commit staged pair | Name failing PDF and inspection rule | `funcInvalidFault` |
| Second PDF replacement fails | Fault | Restore prior PDF pair | Report the failing destination and rollback status | `funcInvalidFault` |

## Implementation Plan

1. Add the focused validation/rendering tool and helper seams without changing
   `methodPrompts` or `slashCommands` semantics.
2. Finalize English chapters 01–05 against the declared authoritative sources.
3. Remove the active async Chinese chapter and perform the chapter renames.
4. Translate the finalized English into accurate, idiomatic Chinese.
5. Run structural checks and editorial/source reviews.
6. Render both PDFs to staging, inspect them, and commit the validated pair.
7. Capture automated results and manual acceptance evidence in the active story
   TASKs before closure.

## Verification Handoff

The authoritative TP definitions and discovery ledger are in
[README_DetailVerifyDesign.md](README_DetailVerifyDesign.md). Planned category
test files are:

- `devBooks/tests/test_action_book_sync_funcValidTypical.py`
- `devBooks/tests/test_action_book_sync_funcValidEdge.py`
- `devBooks/tests/test_action_book_sync_funcInvalidMisuse.py`
- `devBooks/tests/test_action_book_sync_funcInvalidFault.py`

`UnitTesting` proves deterministic source and artifact properties against the
real local filesystem. Final human inspection of both PDFs remains `UserTesting`
after automated GREEN. Its same-ID promotion is owned by
[README_ArchVerifyDesign.md](README_ArchVerifyDesign.md), with execution evidence
recorded in the active story TASKs.

## Review Feedback Resolution

| Finding | Status | Changed evidence |
| --- | --- | --- |
| `DD-REV-01` | Addressed | Detail design and detail verification design moved under `devBooks/`; relative links point to the active story, task plan, story ledger, routing index, and module architecture verification. |
| `DD-REV-02` | Addressed | Chapters 01–03 now name repository-root `methodPrompts/` and `slashCommands/` as authority; installed `.catdd/` trees are secondary mirror checks only. |
| `DD-REV-03` | Addressed | `TP-017..TP-020` retain their IDs and are promoted to [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md). The architecture-verification artifact must receive its owning review before story closure. |
| `DD-REV-04` | Addressed | All 20 unmaterialized TCs are recorded as `GAP` with planned IDs and target files; `discovery_status = GAPS` and `ready_for_implementation = no`. |

No finding was deferred or weakened. Test design remains blocked until the
second detail-design review passes.

## Open Questions

- None. The developer already selected direct Markdown-to-PDF generation,
  English-to-Chinese translation direction, the five-chapter model, and the
  exclusion of unfinished async/CLI material.

## Review Checklist

- Every acceptance criterion has a design impact.
- Source order, translation direction, renderer inputs, PDF outputs, and atomic
  publication behavior are explicit.
- The design can convert every AC into a CaTDD US/AC/TP/TC skeleton.
- Font, renderer, source-gate, stale-PDF, and rollback failures are observable.
- No book or PDF implementation work is started by this design command.

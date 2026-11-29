# MyCaTDD Action Book Detail-Level Verification Design

This document owns the authoritative test points, category routing, discovery
ledger, and `UnitTesting` strategy for the active bilingual Action-book story.
`UserTesting` is retained as a final human publication walkthrough. Its strategy
is promoted under the same TP IDs to the module-scoped
[README_ArchVerifyDesign.md](README_ArchVerifyDesign.md); temporary execution
evidence remains in the active story TASKs.

## Story and Design Inputs

- Story: `US-catddMaintainer-syncBilingualActionBookAndPdfs`
- StoryIdAlias: `US-261129.110338`
- Active story:
  [.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md](../.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md)
- Detail design: [README_DetailDesign.md](README_DetailDesign.md)
- Story ledger: [README_UserStories.md](../README_UserStories.md)
- Verification routing: [README_VerifyDesign.md](../README_VerifyDesign.md)
- Architecture design: N/A; no product architecture boundary or runtime
  topology changes.
- Architecture-level verification design:
  [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md); owns the four
  `UserTesting` promotion rows without introducing a new runtime composition.
- Declared SUT:
  - `devBooks/Action` and `devBooks/ActionZH` documentation bundles
  - `scripts/renderActionBooks.py` publication seams
  - the two accepted PDFs as derived publication artifacts
- Target verification levels: `UnitTesting` for deterministic source/artifact
  checks and `UserTesting` for final editorial/PDF inspection.
- Test scope: `realSysRtm` on the local POSIX/Python filesystem with no network.
- Dynamic evidence location: active story TASKs and test-file comments.

## Verification Constraints and Goals

| Constraint / goal | Source | Why it matters | Observable evidence |
| --- | --- | --- | --- |
| Exactly five correctly numbered chapters in each language | `AC-Typical-01`, `AC-Typical-02`, `AC-Fault-02`; `RULE-04`, `RULE-09` | Prevents the six-chapter/async structure from surviving | Exact filename and order assertions |
| Current method and command claims | `AC-Typical-01`, `EX-01`, `RULE-01` | Keeps Chapters 01–03 aligned with current CaTDD sources | Command-token resolution and editorial source review |
| Correct classical versus modern reference eras | `AC-Typical-05`, `RULE-02`, `RULE-10` | Prevents LLM/Agent material from being mislabeled as ClassicalSWE | Content-boundary checks plus editorial source review |
| Chinese is a structural translation of final English | `AC-Typical-02`, `AC-Typical-04`, `AC-Edge-01`, `RULE-03`, `RULE-05` | Preserves navigation and technical meaning while allowing idiomatic prose | Chapter/heading/code/token/link parity and editorial review |
| Each PDF is derived from its matching Markdown | `AC-Typical-03`, `AC-Misuse-02`, `RULE-04`, `RULE-07` | Detects stale or PDF-derived publication | Source-bundle digest in PDF metadata |
| PDFs are searchable and structurally usable | `AC-Typical-03`, `AC-Typical-04`, `EX-04` | A visually plausible but broken PDF is not a publishable artifact | pypdf text extraction, page structure, font inspection, link handling, visual walkthrough |
| Failed rendering preserves prior accepted outputs | `AC-Fault-01`, `RULE-08` | Prevents destructive partial publication | Byte-identical prior PDFs after injected failure |
| Source defects block replacement | `AC-Fault-02`, `RULE-09` | Keeps invalid chapters from reaching PDF generation | Nonzero validation and named diagnostics |

## Behavior Inventory

| Source reference | Operation / rule / invariant | In-scope variants and dimensions | Questions raised |
| --- | --- | --- | --- |
| `AC-Typical-01`, `EX-01`, `RULE-01` | Load and update the five English chapters from current method/command contracts | Exact set, extra/missing file, current/stale command reference | None |
| `AC-Typical-02`, `EX-02`, `RULE-03`, `RULE-05` | Translate final English into the five-file Chinese edition and perform required renames | Correct set; legacy async present; old 05/06 names retained | None |
| `AC-Typical-03`, `EX-03`, `EX-04`, `RULE-04` | Render each finalized Markdown bundle into its matching PDF | English/Chinese; normal render; missing tool/font; invalid extraction | None |
| `AC-Typical-04`, `RULE-05` | Preserve bilingual chapter, heading, code, technical-token, and semantic coverage | Equal chapter count; heading depth drift; command/code drift; natural prose length variation | None |
| `AC-Typical-05`, `RULE-02`, `RULE-10` | Separate pre-2023 ClassicalSWE from post-LLM/AI-native/Agentic SWE | Correct era placement; misplaced LLM/Agent claim; unsupported citation | None |
| `AC-Edge-01`, `RULE-03`, `RULE-05` | Permit idiomatic Chinese prose without structural drift | Natural paraphrase; shortened prose; retained identifiers and examples | None |
| `AC-Misuse-01`, `CEX-01`, `RULE-06` | Reject active `asyncCodeAgent` and unfinished `specCodeAgentCLI` material | Markdown source; staged PDF; accepted PDF verification | None |
| `AC-Misuse-02`, `CEX-01`, `RULE-04`, `RULE-07` | Reject stale PDFs and PDF-as-source workflows | Digest mismatch; PDF input; missing accepted pair; rerun | None |
| `AC-Fault-01`, `CEX-03`, `RULE-08` | Preserve accepted pair when rendering, inspection, or replacement fails | Renderer unavailable; font unavailable; extraction failure; second replace fails | None |
| `AC-Fault-02`, `CEX-02`, `RULE-09` | Block PDF replacement before render on source structure failure | Missing, extra, non-contiguous, language-mismatched, or forbidden chapter | None |

## Test-Level Assignment and Routing

| TP IDs | Category | `TestLevel` | `TestScope` | Peer reality | Owning design | Promotion reference |
| --- | --- | --- | --- | --- | --- | --- |
| `TP-001..007`, `TP-009`, `TP-017..018`, `TP-020` | Typical | `UnitTesting` except specified `UserTesting` rows | `realSysRtm` | Real local Markdown, PDFs, tools, and filesystem | This document | `TP-017..018`, `TP-020` -> [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) |
| `TP-008`, `TP-010`, `TP-019` | Edge | `UnitTesting` except `TP-019` | `realSysRtm` | Real local bilingual files and PDFs | This document | `TP-019` -> [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) |
| `TP-011..013` | Misuse | `UnitTesting` | `realSysRtm` | Real local files; controlled invalid inputs | This document | N/A |
| `TP-014..016` | Fault | `UnitTesting` | `realSysRtm` | Real filesystem plus injected replace failure | This document | N/A |

Specific `UserTesting` routing:

| TP ID | `TestLevel` | `TestScope` | Strategy owner | Rationale |
| --- | --- | --- | --- | --- |
| `TP-017` | `UserTesting` | `realSysRtm` | [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) + active story TASKs | A maintainer must inspect whether current-source claims are semantically accurate and current. |
| `TP-018` | `UserTesting` | `realSysRtm` | [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) + active story TASKs | Classical/modern source placement requires editorial reference judgment. |
| `TP-019` | `UserTesting` | `realSysRtm` | [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) + active story TASKs | Accurate and idiomatic Chinese cannot be reduced to structural assertions. |
| `TP-020` | `UserTesting` | `realSysRtm` | [README_ArchVerifyDesign.md](README_ArchVerifyDesign.md) + active story TASKs | Final pagination and readable visual output require human inspection. |

These four walkthroughs are not `SysTesting` and do not require a runtime
composition or dependency-double strategy. Architecture verification exists only
to own their `UserTesting` promotion and runtime/evidence matrix; it does not
claim a system architecture change.

## CaTDD x Agile Testing Quadrants Coverage

| CaTDD method axis | Agile quadrant axis | Verification meaning | Required now | Suggested evidence |
| --- | --- | --- | --- | --- |
| P0 Typical | Q1/Q2 Support | Five-chapter source, translation, render, digest, and PDF baseline | Yes | `test_action_book_sync_funcValidTypical.py`; manual `TP-017..018`, `TP-020` |
| P0 Edge | Q1/Q2/Q3 | Natural Chinese adaptation without technical or structural drift | Yes | `test_action_book_sync_funcValidEdge.py`; manual `TP-019` |
| P0 Misuse | Q1/Q3 | Async/CLI leakage, stale PDF, and PDF-as-source rejection | Yes | `test_action_book_sync_funcInvalidMisuse.py` |
| P0 Fault | Q1/Q4 | Renderer/font/inspection failures and recoverable two-file replacement | Yes | `test_action_book_sync_funcInvalidFault.py` |
| P1 Design | Q1/Q4 | No additional internal state machine, capability, interaction, or concurrency model is introduced beyond the transaction tested as Fault behavior | No | `@[NoTestPoints]: no source-backed P1 model in this story` |
| P2 Quality | Q4 | No latency, throughput, compatibility-matrix, configuration-precedence, security-threat, or diagnosis-schema budget is specified | No | `@[NoTestPoints]: no source-backed P2 quality budget in this story` |
| P3 Addons | Q2/Q3 | The final books themselves are the learning surface; no separate executable demo is promised | No | `@[NoTestPoints]: no separate demo/example obligation` |

## Test-Point Discovery Ledger

The TP ID is story-scoped. TC numbers are allocated independently and do not
encode AC ownership.

| TP ID | Owning AC | Covering TC | Source / rule | Setup and action | Observable oracle | Category | TestLevel | Disposition / target |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `US-261129.110338-TP-001` | `US-261129.110338-AC-Typical-01` | `US-261129.110338-TC-001` | `EX-01`, `RULE-01`, `RULE-04` | Load `devBooks/Action/*.md` from repository root | Exactly the five expected basenames appear in required order; missing/extra Markdown rejects | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-001` |
| `US-261129.110338-TP-002` | `US-261129.110338-AC-Typical-01` | `US-261129.110338-TC-002` | `EX-01`, `RULE-01` | Extract command tokens from Chapters 01–03 and check required source vocabulary | Every command token resolves to a current portable command/template, required method/command concepts are present, prohibited old current claims are absent | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-002` |
| `US-261129.110338-TP-003` | `US-261129.110338-AC-Typical-02` | `US-261129.110338-TC-003` | `EX-02`, `RULE-04`, `RULE-06` | Load `devBooks/ActionZH/*.md` after synchronization | Exactly the five expected Chinese basenames exist; async chapter and old 05/06 names are absent | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-003` |
| `US-261129.110338-TP-004` | `US-261129.110338-AC-Typical-02` | `US-261129.110338-TC-004` | `EX-02`, `RULE-03`, `RULE-05` | Compare each Chinese chapter to its English counterpart | Chapter count/order, heading-depth sequence, fenced-code count, and required semantic section markers align | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-004` |
| `US-261129.110338-TP-005` | `US-261129.110338-AC-Typical-03` | `US-261129.110338-TC-005` | `EX-03`, `RULE-04`, `RULE-07` | Read each accepted PDF metadata and recompute its Markdown digest | PDF language/path and digest exactly match its five-file Markdown bundle | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-005` |
| `US-261129.110338-TP-006` | `US-261129.110338-AC-Typical-03` | `US-261129.110338-TC-006` | `EX-04`, `RULE-04` | Parse both accepted PDFs with pypdf and extracted text | Each PDF is non-encrypted, A4, multi-page, has searchable chapter titles/representative headings, and contains visible code text | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-006` |
| `US-261129.110338-TP-007` | `US-261129.110338-AC-Typical-04` | `US-261129.110338-TC-007` | `EX-02`, `EX-04`, `RULE-05` | Compare source structure and accepted PDF reports for both languages | Chapter titles/order, structural section counts, code blocks, technical tokens, and link targets align where translation is direct | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-007` |
| `US-261129.110338-TP-008` | `US-261129.110338-AC-Typical-04` | `US-261129.110338-TC-008` | `RULE-05`, `AC-Edge-01` | Extract command IDs, code-block bodies, identifiers, and source link destinations from both editions | Technical commands, code examples, identifiers, and link targets are preserved across translation | Edge | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidEdge.py#TC-008` |
| `US-261129.110338-TP-009` | `US-261129.110338-AC-Typical-05` | `US-261129.110338-TC-009` | `EX-05`, `EX-06`, `RULE-02`, `RULE-10` | Inspect Chapters 04–05 source-boundary markers | Chapter 04 identifies ClassicalSWE without treating LLM/Agent methods as classical; Chapter 05 identifies post-LLM, Spec-Driven, AI-native, and Agentic SWE | Typical | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidTypical.py#TC-009` |
| `US-261129.110338-TP-010` | `US-261129.110338-AC-Edge-01` | `US-261129.110338-TC-010` | `EX-02`, `RULE-03`, `RULE-05` | Compare structurally after allowing Chinese prose lengths and wording to vary | No section, code block, command, identifier, or technical instruction is dropped/reordered by idiomatic adaptation | Edge | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcValidEdge.py#TC-010` |
| `US-261129.110338-TP-011` | `US-261129.110338-AC-Misuse-01` | `US-261129.110338-TC-011` | `CEX-01`, `RULE-06` | Scan active Markdown and extracted PDF text for forbidden material | `04_asyncCodeAgent.md`, `asyncCodeAgent`, and unfinished `specCodeAgentCLI` claims are absent | Misuse | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidMisuse.py#TC-011` |
| `US-261129.110338-TP-012` | `US-261129.110338-AC-Misuse-02` | `US-261129.110338-TC-012` | `CEX-01`, `RULE-04`, `RULE-07` | Modify a temporary Markdown copy after PDF creation and run verification | Stale source/PDF pair is rejected and the need to rerender from Markdown is reported | Misuse | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidMisuse.py#TC-012` |
| `US-261129.110338-TP-013` | `US-261129.110338-AC-Misuse-02` | `US-261129.110338-TC-013` | `RULE-04`, `RULE-07` | Pass a PDF path where a Markdown chapter source is required | Renderer rejects PDF-as-source with a source-type diagnostic and writes no output | Misuse | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidMisuse.py#TC-013` |
| `US-261129.110338-TP-014` | `US-261129.110338-AC-Fault-01` | `US-261129.110338-TC-014` | `CEX-03`, `RULE-08` | Inject renderer or font failure while accepted PDFs exist | Accepted PDFs remain byte-identical; staging is cleaned or quarantined; failure names the prerequisite | Fault | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidFault.py#TC-014` |
| `US-261129.110338-TP-015` | `US-261129.110338-AC-Fault-01` | `US-261129.110338-TC-015` | `CEX-03`, `RULE-08` | Stage two valid PDFs and inject failure replacing the second | Both prior accepted PDFs are restored byte-identically and failure names the second destination | Fault | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidFault.py#TC-015` |
| `US-261129.110338-TP-016` | `US-261129.110338-AC-Fault-02` | `US-261129.110338-TC-016` | `CEX-02`, `RULE-09` | Present a missing, extra, non-contiguous, language-mismatched, or forbidden chapter set | Validation fails before render and names the offending file/parity mismatch; accepted outputs remain untouched | Fault | `UnitTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_funcInvalidFault.py#TC-016` |
| `US-261129.110338-TP-017` | `US-261129.110338-AC-Typical-01` | `US-261129.110338-TC-017` | `EX-01`, `RULE-01` | Maintainer independently compares Chapters 01–03 with the checked-out repository-root method and command sources | Representative claims, command families, lifecycle stages, and current terminology agree; stale claims are recorded and corrected | Typical | `UserTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_userAcceptance.py#TC-017` |
| `US-261129.110338-TP-018` | `US-261129.110338-AC-Typical-05` | `US-261129.110338-TC-018` | `EX-05`, `EX-06`, `RULE-02`, `RULE-10` | Maintainer reviews Chapters 04–05 against the declared classical and modern source sets | Each cited claim is relevant and honestly placed; no citation quota is required and no unsupported claim is accepted | Typical | `UserTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_userAcceptance.py#TC-018` |
| `US-261129.110338-TP-019` | `US-261129.110338-AC-Edge-01` | `US-261129.110338-TC-019` | `EX-02`, `RULE-03`, `RULE-05` | Reviewer reads English and Chinese sections side by side | Chinese is accurate, idiomatic, and technically faithful; structural and instructional drift is absent | Edge | `UserTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_userAcceptance.py#TC-019` |
| `US-261129.110338-TP-020` | `US-261129.110338-AC-Typical-03` | `US-261129.110338-TC-020` | `EX-04`, `RULE-04` | Reviewer opens both final PDFs page by page | Text, CJK glyphs, code blocks, links, headings, and pagination are readable with no clipping or truncation | Typical | `UserTesting` | DESIGNED: `devBooks/tests/test_action_book_sync_userAcceptance.py#TC-020` |

## Discovery Sweep Accounting

| Sweep dimension | Result |
| --- | --- |
| P0 operations and outcomes | English refresh, Chinese translation/renames, dual PDF rendering, stale-PDF verification, failure rollback |
| P0 input partitions | Exact five-file set; missing/extra file; legacy six-file set; final Markdown; PDF-as-input |
| P0 boundaries | Four/five/six chapter sets; old 05/06 names versus new 04/05; zero versus present source links |
| P0 relationships | English-to-Chinese structural parity; source bundle to PDF digest; staged pair to accepted pair |
| P0 usage sequences | First generation; repeat generation; verification after source change; retry after failure |
| P0 dependency failures | Renderer unavailable, CJK font unavailable, text extraction failure, first replacement succeeds but second fails |
| P0 production differences | Local macOS fonts and Python package versions; A4 rendering; no network assumptions |
| P1 model | No internal state/capability/interaction/concurrency source beyond the publication transaction; transaction behavior is verified as Fault |
| P2 quality | No source-defined performance, robustness duration, compatibility matrix, configuration precedence, diagnosis schema, or security threat model |
| P3 addons | No separate tutorial/demo artifact; the books are the user-facing result |

## Discovery Gate Report

```text
Scope/SUT: devBooks source bundles, renderActionBooks publication seams, and derived PDFs
In-scope classes: P0 Functional Typical, Edge, Misuse, Fault
Domain profiles: local documentation publication; no embedded/service/LLM runtime profile
Source references: active story AC/RULE/EX/CEX; rendered ACs; DetailDesign; repository-root methodPrompts/ and slashCommands/; declared refDocs sets
Inventory and ledger location: README_DetailVerifyDesign.md
Verification methods: Python unittest + real temporary/local filesystem; pypdf/pdfinfo-style inspection; manual source/language/PDF walkthroughs
Dimensions considered: operations, exact files, chapter boundaries, bilingual relationships, rerun, stale PDF, renderer/font/injection faults, production font differences
Sampling limits: editorial source and translation quality are sampled by representative high-risk sections rather than every sentence
Verification design routing: TP-001..016 detail-level UnitTesting; TP-017..020 promoted by the same ID to README_ArchVerifyDesign.md
Review provenance: source-first drafting from the active story and current checked-out sources; self-audit verified 10/10 AC ownership, 20 unique TP rows, and one planned TC per TP
Disposition counts: DESIGNED 20 / QUESTION 0 / EXCLUDED 0 / REFERRED 0 / GAP 0
Cardinality gate: PASS (10/10 ACs own at least one TP; every TP has exactly one declared TC)
discovery_status: PASS
test_design_status: P0 and UserTesting skeletons declared
skeleton_review_status: PASS
impl_test_status: 20 GREEN; no BROKEN_TEST
pre_code_review_status: PASS
product_review_status: PASS
post_code_review_status: PASS
ready_for_implementation: yes
Residual risk: automated checks prove structure/provenance, not prose accuracy; TP-017..020 explicitly cover the editorial gap
Review evidence: source-first review reconciled 10/10 ACs, 20/20 TPs, 20/20 TCs; all four P0 categories present; no VIOLATED/UNKNOWN transformation
Next action: SPEC_commitStoryWorks(pre_close)
```

## Submodule Verification Strategy

| Unit | SUT boundary | Fixtures / seams | Oracle | Owned TPs |
| --- | --- | --- | --- | --- |
| English source bundle | `load_chapter_set`, `validate_source_bundle` | Real repo files; temporary malformed copies | Exact set, command resolution, era markers, no forbidden material | `TP-001..002`, `TP-009`, `TP-017..018` |
| Chinese source bundle | Source and bilingual comparators | Real repo files; temporary legacy layouts | Exact set, structure/technical parity, no async | `TP-003..004`, `TP-008`, `TP-010..011`, `TP-019` |
| PDF render and inspection | `render_markdown_bundle`, `inspect_pdf`, `--verify` | Staged temp output; real local fonts and Python packages | Digest, text, fonts, page count, code, links | `TP-005..007`, `TP-020` |
| Publication transaction | `commit_pdf_pair` | Temporary prior/current pair; injected replace failure | Byte-identical rollback and named diagnostic | `TP-014..016` |
| Stale/PDF-source rejection | Source digest and source loader | Temporary modified Markdown and invalid PDF input | Rejection without output mutation | `TP-012..013` |

## Test Approach Design

| Approach area | Decision | Why it fits | Review signal |
| --- | --- | --- | --- |
| SUT declaration | `devBooks` bundles plus `scripts/renderActionBooks.py` seams | The product is publication sources and a local deterministic tool | Each test names SUT and level |
| Fixture data | Real repository artifacts plus isolated temporary malformed copies | Proves current deliverables while allowing deterministic fault injection | No test mutates accepted PDFs except through the transaction seam |
| Mocking / simulation | No dependency doubles; inject only `os.replace` failure seam | The real filesystem and local tools are the production path | Blind spot limited to OS failure timing |
| Assertions | Exact sets, digest equality, extracted text/fonts, byte-preserved prior PDFs | Observes user-facing output and destructive-risk behavior | No assertions on implementation-private calls alone |
| Manual inspection | Source walkthrough, bilingual review, page-by-page PDF review | Editorial accuracy and visual quality are not fully mechanizable | Evidence recorded with reviewed revisions and observer |

## User Acceptance Walkthrough

These walkthroughs are required by the story completion conditions and are
recorded in the active story TASKs after automated checks pass.

| Walkthrough | AC / TP | Procedure | Required evidence |
| --- | --- | --- | --- |
| `UA-01` | `AC-Typical-01`, `TP-017` | Compare representative Chapter 01–03 claims and all command families against repository-root `methodPrompts/` and `slashCommands/` | Checked sections, corrected stale findings, reviewer, date |
| `UA-02` | `AC-Typical-05`, `TP-018` | Review Chapter 04 classical and Chapter 05 modern claims against the declared source sets | Source-to-claim notes and confirmation that no unsupported/misplaced claim remains |
| `UA-03` | `AC-Typical-02`, `AC-Typical-04`, `AC-Edge-01`, `TP-019` | Read English/Chinese sections side by side | Confirmation of accurate idiomatic Chinese, matching technical meaning, and no structural drift |
| `UA-04` | `AC-Typical-03`, `AC-Typical-04`, `TP-020` | Open both PDFs from page 1 to final page | Page count, readability, CJK glyph, code, link, and pagination observations |

## Lightweight Evidence Handoff

| Verification area | AC scope | Evidence owner | Evidence location | Status meaning |
| --- | --- | --- | --- | --- |
| Source structure and bilingual parity | P0 Typical/Edge | Detail test suite | `devBooks/tests/` | PLANNED -> RED -> GREEN |
| Markdown-to-PDF provenance and structure | P0 Typical/Misuse | Detail test suite | `devBooks/tests/` + accepted PDF metadata | PLANNED -> GREEN |
| Failure rollback | P0 Fault | Detail test suite | Temporary-directory test output | PLANNED -> RED -> GREEN |
| Editorial source/translation/PDF review | P0 Typical/Edge/User | Maintainer | Active story TASKs (`UA-01..04`) | PLANNED -> PASS |

## Risks and Deferred Coverage

| Risk / deferred area | Reason | Owner / trigger | Required evidence before close |
| --- | --- | --- | --- |
| Automated structure checks can pass while prose is wrong | Editing quality is semantic | Maintainer / `TP-017..019` | Documented source and bilingual walkthroughs |
| CJK font availability differs by host | The renderer uses installed macOS fonts | Publication operator | Staged render and embedded-font inspection on the actual publication host |
| Markdown features may exceed the lightweight renderer | The story forbids reconstructing the historical custom renderer | Publication operator | Actual chapter render plus page-by-page inspection; unsupported constructs must fail visibly |
| PDF binary bytes vary with metadata/time | PDF generation is not byte-reproducible | Verifier | Compare source digest and semantic extraction, not whole-PDF checksums |
| No SysTesting architecture surface | No service/module composition change | Architecture design remains skipped | Module architecture verification contains only the four required UserTesting promotions |

## Open Questions

- None.

## Review Checklist

- The behavior inventory was derived from the active story before test skeletons
  were created.
- Every AC owns at least one TP, and every TP names one planned covering TC.
- P0 Typical, Edge, Misuse, and Fault are all represented.
- Required source, renderer, PDF, stale-artifact, and rollback oracles are
  concrete and observable.
- P1/P2/P3 non-applicability has a source-backed scope reason rather than a
  blank omission.
- `UserTesting` obligations retain their TP IDs and name the module-scoped
  architecture-verification owner.

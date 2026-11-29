# MyCaTDD Action Book Architecture-Level Verification Design

This module-scoped verification design owns only the `UserTesting` strategy
promoted from the Action-book detail verification ledger. The story does not
change runtime architecture, service composition, deployment topology, or peer
dependencies, so no `README_ArchDesign.md` is created.

## Story and Design Inputs

- Story: `US-catddMaintainer-syncBilingualActionBookAndPdfs`
- StoryIdAlias: `US-261129.110338`
- Active story:
  [.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md](../.catdd/spec/doingUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md)
- Detail design: [README_DetailDesign.md](README_DetailDesign.md)
- Detail-level verification design:
  [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md)
- Verification routing: [README_VerifyDesign.md](../README_VerifyDesign.md)
- Architecture design: N/A; this is verification ownership only.
- Target runtime: local POSIX/macOS publication host with the repository
  checked out, Python `markdown`/`reportlab`/`pypdf`, and an installed CJK font.
- Dynamic evidence: active story TASKs.

## Level-and-Boundary Map

| `TestLevel` | Assembly under test | What it proves | What it does not prove | Design owner |
| --- | --- | --- | --- | --- |
| `UserTesting` | Final five-chapter Markdown sets and both accepted PDFs | Current-source accuracy, reference-era judgment, idiomatic Chinese fidelity, and visible PDF usability | Deterministic source structure, transaction rollback, or PDF-byte provenance; those remain `UnitTesting` in the detail design | This document |
| `SysTesting` | N/A | No system composition or runtime integration is introduced | Not applicable | N/A |
| `UnitTesting` | N/A here | Covered by [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md) | Not owned by this document | Detail design |

## Verification Constraints and Goals

| Constraint / goal | Source | Why it matters | Observable evidence |
| --- | --- | --- | --- |
| Chapters 01–03 agree with current method/command sources | `AC-Typical-01`, `TP-017` | Prevent stale command, lifecycle, and terminology teaching | Completed source walkthrough with reviewed paths, findings, reviewer, and date |
| Chapter 04/05 reference eras remain correct | `AC-Typical-05`, `TP-018` | Prevent LLM/Agent material from being labeled ClassicalSWE | Source-to-claim notes using the declared classical and modern reference sets |
| Chinese is accurate, idiomatic, and semantically aligned | `AC-Edge-01`, `TP-019` | Structural checks cannot judge translation quality | Side-by-side bilingual review with drift findings closed |
| Both PDFs are readable end to end | `AC-Typical-03`, `TP-020` | Searchable text alone does not prove readable pagination or glyphs | Page-by-page inspection record covering text, CJK glyphs, code, links, headings, and pagination |

## Target Runtime Environment Matrix

| Env ID | Composition and versions | Host facts | Difference from unit test | Levels verified | Evidence artifact |
| --- | --- | --- | --- | --- | --- |
| `ENV-ABOOK-LOCAL` | Python 3.12-class runtime; installed `markdown`, `reportlab`, and `pypdf`; STHeiti Medium or approved Unicode CJK fallback | Local macOS/POSIX filesystem; A4 PDF viewer; no network dependency | Adds human judgment of source accuracy, translation quality, and visual PDF usability | `UserTesting` | Active story TASKs `UA-01..UA-04` and `TP-017..TP-020` |

## Peer, Dependency, and Double Credibility

| Boundary | Real / fake / simulator / recorded | Why this is credible | Known blind spot | Mitigation |
| --- | --- | --- | --- | --- |
| Method and command sources | Real repository files | The book must match the checked-out sources | A reviewer may sample the wrong generation of sources | Require repository-root paths plus source revision/date in evidence |
| Classical and modern reference records | Real local `refDocs` files | Claims must trace to the declared corpus | Editorial judgment is not mechanically exhaustive | Sample high-risk claims and list every reviewed source set |
| Final PDF viewer | Real local PDF application | Proves actual human-visible output | Viewer-specific pagination differences may remain | Record viewer/application and inspect extracted text separately |

## System-Scope Quality Scenarios

| Category | Stimulus -> response measure | Environment | Evidence | Owner |
| --- | --- | --- | --- | --- |
| Diagnosis | Reviewer cannot support a book claim from a current source -> the claim is corrected, qualified, or removed | `ENV-ABOOK-LOCAL` | Source walkthrough notes | Maintainer |
| Robust | A PDF page contains clipped code, unreadable CJK, or broken pagination -> publication is rejected until corrected | `ENV-ABOOK-LOCAL` | Page-by-page checklist | Maintainer |

## Quadrant Balance and Evidence Ownership

| Agile quadrant | Levels that cover it | Environment / evidence owner | Uncovered-quadrant risk |
| --- | --- | --- | --- |
| Q1 Technology/Support | Detail `UnitTesting` (outside this document) | Automated test files | Covered by detail verification |
| Q2 Business/Support | `UserTesting` `TP-017..TP-020` | Maintainer, `ENV-ABOOK-LOCAL` | Editorial evidence may be too vague; require named sections and findings |
| Q3 Business/Critique | `UserTesting` source, translation, and PDF review | Maintainer | Reviewer may approve without adversarial reading; require explicit corrective findings |
| Q4 Technology/Critique | Detail Fault tests plus PDF visual inspection | Automated tests + maintainer | Automated structure may pass while visual output is poor; `TP-020` closes the visible gap |

## Promoted Test Points from Detail Design

| TP ID | Obligation from detail ledger | Promoted level | Environment | Evidence owner | Detail reference |
| --- | --- | --- | --- | --- | --- |
| `US-261129.110338-TP-017` | Verify Chapters 01–03 against current repository-root method/command sources | `UserTesting` | `ENV-ABOOK-LOCAL` | Maintainer | [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md) |
| `US-261129.110338-TP-018` | Verify ClassicalSWE versus post-LLM/Agentic source placement | `UserTesting` | `ENV-ABOOK-LOCAL` | Maintainer | [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md) |
| `US-261129.110338-TP-019` | Verify accurate, idiomatic Chinese without structural or technical drift | `UserTesting` | `ENV-ABOOK-LOCAL` | Maintainer | [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md) |
| `US-261129.110338-TP-020` | Verify final PDF readability, glyphs, code, links, headings, and pagination | `UserTesting` | `ENV-ABOOK-LOCAL` | Maintainer | [README_DetailVerifyDesign.md](README_DetailVerifyDesign.md) |

All four promotions are currently draft gaps until their manual TC evidence is
recorded in the active story TASKs. This document owns strategy, not live
RED/GREEN or acceptance status.

## Evidence, Gates, and Equipment Ownership

| Gate / evidence | Runs where | Owner | Artifact | Status meaning |
| --- | --- | --- | --- | --- |
| Source/current-method walkthrough | Local repository | Maintainer | Story TASKs `UA-01` / `TC-017` | Planned until reviewer and findings are recorded |
| Reference-era walkthrough | Local repository and `refDocs` | Maintainer | Story TASKs `UA-02` / `TC-018` | Planned until source-to-claim notes exist |
| Bilingual translation review | Local repository | Maintainer | Story TASKs `UA-03` / `TC-019` | Planned until drift review is recorded |
| Final PDF page walkthrough | Local PDF viewer | Maintainer | Story TASKs `UA-04` / `TC-020` | Planned until both editions are inspected end to end |

## Embedded and Digital Media Verification Points

Embedded software points: not applicable.

Digital video/audio points: not applicable. PDF pagination and typeface
readability are covered by `TP-020`.

## Review Checklist

- Every `UserTesting` obligation is promoted under the same TP ID.
- The runtime environment and evidence owner are explicit.
- User-level evidence does not replace detail-level structural or fault tests.
- Live status remains in story TASKs.
- No architecture design or runtime-topology claim is implied.

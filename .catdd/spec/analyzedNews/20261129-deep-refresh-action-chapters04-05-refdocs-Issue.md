---
status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-11-29
analysis_mode: BRAINSTORM
analysis_depth: exhaustive
generated_todo_story:
  - .catdd/spec/todoUS/20261129-deeply-refresh-classicswe-chapter04-UserStory.md
  - .catdd/spec/todoUS/20261129-deeply-refresh-beyondxyzspec-chapter05-UserStory.md
project_story_ledger: README_UserStories.md
related_closed_story: .catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md
---

# Deeply Refresh CaTDD in Action Chapters 04–05 From Reference Records

## Import Metadata

- **Input classification:** `research`
- **Import date:** 2026-11-29
- **Import mode:** `inline`
- **Execution mode:** `manualMode`
- **Source:** Current developer conversation and
  `.catdd/spec/WorkingProcessLog.md`, entry
  `2026-11-29 — Reference-Depth Gap After Action Book Closure`
- **Related closed work:** `US-catddMaintainer-syncBilingualActionBookAndPdfs`
  (`US-261129.110338`), commits `e07c802` and `7be3664`

## Observed Behavior

- English `devBooks/Action/04_applyClassicSWE.md` received no content changes in
  the book-sync commit.
- English `devBooks/Action/05_beyondXyzSpec.md` received only a five-line
  paragraph naming the post-LLM, AI-native, and Agentic landscape.
- The current Chapter 05 does not meaningfully integrate many of the declared
  modern records: EPIC, PRDBench, SeGa, Zero2Repo, DSPy, FeatureLoop,
  RepoMaster, TENET, HiddenLens, InteractivePRD, or the agentic-SWE surveys.
- The current Chapter 04 does not distinguish and integrate the insights from
  the full classical corpus covering agile testing, BDD/specification by
  example, DDD, architecture practice, architecture documentation, C4, model-
  based architecture, TDD for embedded systems, and living documentation.
- The book-sync tests primarily verified visible era markers and structural
  parity; they did not require a source-to-claim editorial inventory.
- No artifact records which substantial idea or claim came from each reviewed
  reference record.

## Expected Behavior

The developer explicitly expects a **deep and insightful** refresh of both
chapters from `refDocs`, not a shallow filename check, citation quota, or
superficial marker update.

The refreshed chapters should:

- Synthesize the distinctly valuable ideas and tensions introduced by each
  relevant source set.
- Show where classical TDD, BDD, DDD, architecture, visualization, and living
  documentation remain foundational.
- Show where post-LLM specification-driven, AI-native, and Agentic SWE extend,
  challenge, automate, or fail to replace those foundations.
- Compare those ideas honestly with CaTDD rather than merely listing tools,
  papers, or citations.
- Preserve the approved chapter boundary: Chapter 04 is ClassicalSWE concepts
  independent of LLM/Agent methods; Chapter 05 is the post-LLM/Agentic
  landscape.
- Translate the finalized English into Chinese rather than performing an
  independent Chinese research pass.

## Reference Areas To Reconcile

- **Chapter 04:** all 14 classical PDFs under `refDocs/pdfs/`, plus
  `refDocs/books/Fundamentals-of-Software-Architecture-2e_vs_CaTDD.md`.
- **Chapter 05:** the 19 modern records named by the closed story under
  `refDocs/blogs/`, `refDocs/papers/`, and `refDocs/epubs/`.
- **Modern topics include:** AI agents, DSPy, TDD inside agent loops,
  AI-assisted automated testing, Spec-Driven Development, Agentic SWE surveys,
  EPIC, PRD synthesis and benchmarks, Zero2Repo, SeGa, and specification-driven
  property-based tests.

## Explicit Constraints

- No citation quota; select references according to the insight they contribute.
- Every material claim must remain traceable to a current reference record.
- Do not treat `BDD-in-Action` as post-LLM merely because its publication date
  is 2023; classify by the method it explains.
- Do not add `asyncCodeAgent` or unfinished `specCodeAgentCLI` material.
- Do not weaken the finalized five-chapter structure.

## Resolved Analysis Decision

The editorial method was selected in `SPEC_analyzeIssue`: use thematic synthesis
in each chapter plus a shared source-to-claim insight ledger. This preserves
insight quality without imposing a citation quota. Chapter 04 and Chapter 05
were split into separate stories, and method/command refinements were deferred
to a follow-up issue after both chapters are refreshed.

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer | Asked why the completed book update did not include many material updates from `refDocs`. | Expected the chapters to be updated deeply and insightfully, not superficially. | Established the observed-vs-expected gap. |
| 2 | CodeAgent | Proposed thematic synthesis, per-source atlas, one combined story, and citation-quota alternatives. | Developer selected Candidate A and requested that method/command refinement ideas become a new issue after Chapter 04/05 refinement. | Split into Chapter 04 and Chapter 05 stories; method/command changes deferred. |
| 3 | CodeAgent | Asked whether to split the work and use thematic synthesis plus a source-to-claim ledger. | Developer answered “yes … I chose A of course” and requested a later method/command refinement issue. | Final story shape: two independent chapter stories sharing one insight ledger and deferred refinement harvest. |

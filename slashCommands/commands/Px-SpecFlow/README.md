# Px-SpecFlow Command Templates

This directory contains `SPEC_*` command templates for the CaTDD SpecCoding lifecycle.

`SPEC_*` commands orchestrate issue, story, design, test, implementation, review, CI, and closure work. They are flow commands, not CaTDD category definitions. Method semantics remain in `methodPrompts`.

Persist team-shared artifacts such as `.catdd/metaspec/projectContext.md`, `.catdd/metaspec/pendingNews/`, `.catdd/metaspec/analyzedNews/`, `.catdd/metaspec/todoUS/`, `.catdd/metaspec/doingUS/`, `.catdd/metaspec/suspendUS/`, `.catdd/metaspec/abortUS/`, `.catdd/metaspec/doneUS/`, project-root `README*` SPEC docs, tests, and product code. Keep local-only traces such as `.catdd/metaspec/WorkingProcessLog.md` gitignored.

## Command Map

| Command | Purpose |
| --- | --- |
| [SPEC_initProjectContext](SPEC_initProjectContext.md) | Create initial project context. |
| [SPEC_updateProjectContext](SPEC_updateProjectContext.md) | Refresh project context after facts change. |
| [SPEC_importIssue](SPEC_importIssue.md) | Import issue, bug, defect, or support problem into pending work. |
| [SPEC_importFeature](SPEC_importFeature.md) | Import feature request, enhancement, or product idea into pending work. |
| [SPEC_importUserStory](SPEC_importUserStory.md) | Import existing structured user story or AC slices directly into todo stories. |
| [SPEC_importProductRequire](SPEC_importProductRequire.md) | Import a PRD, BRD, SRS, RFP, or product brief into pending Product Requirements intake without analysis. |
| [SPEC_analyzeIssue](SPEC_analyzeIssue.md) | Analyze pending issue input, archive raw input, and generate a repair-oriented user story. |
| [SPEC_analyzeFeature](SPEC_analyzeFeature.md) | Analyze pending feature input, archive raw input, and generate a value-oriented user story. |
| [SPEC_analyzeProductRequire](SPEC_analyzeProductRequire.md) | Decompose, advance waves, or reconcile revisions with Quality Gateway, elicitation checkpoints, invariants, tail conservation, and product/interface separation. |
| [SPEC_analyzeAbortedUserStory](SPEC_analyzeAbortedUserStory.md) | Re-analyze aborted story evidence into a later todo story. |
| [SPEC_whatsNextTask](SPEC_whatsNextTask.md) | Recommend the next SpecCoding task from current lifecycle state. |
| [SPEC_whatsWrong](SPEC_whatsWrong.md) | Switch a `manualMode` session from SpecCoding into VibeCoding when the Flow cannot name what is wrong, then reconcile findings back into the Flow. |
| [SPEC_openUserStory](SPEC_openUserStory.md) | Move a selected user story into active work. |
| [SPEC_makePlan](SPEC_makePlan.md) | Create the active story TASKs artifact and choose the next SPEC step. |
| [SPEC_updateMadePlan](SPEC_updateMadePlan.md) | Synchronize `[ ]`/`[x]` status and progressively refine the active story TASKs artifact across phase transitions, rework, or drift checkpoints. |
| [SPEC_updateUserStory](SPEC_updateUserStory.md) | Update requirement-oriented README_UserStory and README_UserGuide for the active story. |
| [SPEC_clearStoryIntent](SPEC_clearStoryIntent.md) | Clear mutual developer and CodeAgent intent before design starts. |
| [SPEC_takeArchDesign](SPEC_takeArchDesign.md) | Produce high-level architecture design and module boundaries. |
| [SPEC_reviewArchDesign](SPEC_reviewArchDesign.md) | Review architecture quality before detailed design begins. |
| [SPEC_updateArchDesign](SPEC_updateArchDesign.md) | Revise architecture design after review feedback. |
| [SPEC_takeDetailDesign](SPEC_takeDetailDesign.md) | Produce detailed design and acceptance criteria. |
| [SPEC_reviewDetailDesign](SPEC_reviewDetailDesign.md) | Review detailed design quality before final story readiness review. |
| [SPEC_reviewUserStory](SPEC_reviewUserStory.md) | Review story, acceptance criteria, and design readiness. |
| [SPEC_updateDetailDesign](SPEC_updateDetailDesign.md) | Revise detail design after review feedback. |
| [SPEC_designTests](SPEC_designTests.md) | Design CaTDD unit test skeletons for the active story. |
| [SPEC_implTests](SPEC_implTests.md) | Implement selected test cases. |
| [SPEC_reviewImplTests](SPEC_reviewImplTests.md) | Review implemented unit tests for the active story. |
| [SPEC_implProductCodes](SPEC_implProductCodes.md) | Implement product code to satisfy tests. |
| [SPEC_refactTests](SPEC_refactTests.md) | Refactor GREEN unit tests without changing behavior. |
| [SPEC_reviewProductCodes](SPEC_reviewProductCodes.md) | Review implementation quality and traceability. |
| [SPEC_suspendUserStory](SPEC_suspendUserStory.md) | Suspend an active story into suspendUS while preserving a durable work reference. |
| [SPEC_resumeUserStory](SPEC_resumeUserStory.md) | Resume a suspended story back into active work. |
| [SPEC_abortUserStory](SPEC_abortUserStory.md) | Move an unsafe active story to abortUS for later analysis or next-round improvement. |
| [SPEC_partialCloseUserStory](SPEC_partialCloseUserStory.md) | Split accepted and rejected scope, close the accepted portion, and preserve the rejected portion in abortUS. |
| [SPEC_patchOriginalCaTDD](SPEC_patchOriginalCaTDD.md) | Patch effective installed-project CaTDD modifications back to the original CaTDD repository. |
| [SPEC_commitPreStoryWorks](SPEC_commitPreStoryWorks.md) | Commit the pre-story intake/analysis span before `SPEC_openUserStory`. |
| [SPEC_commitStepWorks](SPEC_commitStepWorks.md) | Commit one verified lifecycle step inside the story span. |
| [SPEC_commitStoryWorks](SPEC_commitStoryWorks.md) | Commit the whole `openUserStory -> closeUserStory` span as the just-done-story commit. |
| [SPEC_commitWorks](SPEC_commitWorks.md) | Generate a general, story-agnostic commit message from staged files first, most recently modified files second. |
| [SPEC_closeUserStory](SPEC_closeUserStory.md) | Move completed story to done state. |
| [SPEC_mergeWorks](SPEC_mergeWorks.md) | Merge a closed story branch into the target branch when integration is still required. |

## Contract

All commands should follow [SPEC_slashCommandTemplate](../../SPEC_slashCommandTemplate.md) and the lifecycle in [Px-SpecFlow flow](../../flows/Px-SpecFlow.md).

Px-SpecFlow runs in `manualMode` by default. When an entry command is invoked with `execution_mode: autonomousMode`, autonomous execution is supported strictly and ONLY for `implementation-oriented` stories. Requirements and architecture work require developer confirmation and must remain in `manualMode`.

Commits are split by span, not by file set. `SPEC_makePlan` records the commit plan in the paired `*-UserStory-Tasks.md`: `SPEC_commitPreStoryWorks` covers the intake/analysis span before the story opens, `SPEC_commitStepWorks` covers planned step boundaries inside the story span, `SPEC_commitStoryWorks` covers the whole `openUserStory -> closeUserStory` span including terminal lifecycle/meta changes (`post_close` after close, `span_end` after partial close, abort, or suspend), and `SPEC_commitWorks` stays the general story-agnostic commit command. In `manualMode` the span commands are options the developer chooses; in `autonomousMode` they are the defaults.

Each command should declare its CoT pattern (`ReACT`, `ToT`, or `Linear`) as described in the template.

## Product Requirements Source Contract Design

The active `US-261118.221254` source-contract story uses two design artifacts
inside the approved `slashCommands/` tree:

- [Product Requirements Detail Design](../../tests/README_ProductRequirementsDetailDesign.md)
  defines command ownership, inputs, outputs, transitions, failure behavior,
  and implementation order.
- [Product Requirements Verification Design](../../tests/README_DetailVerifyDesign.md)
  owns the authoritative `UnitTesting` TP/TC mapping for the 15 active ACs.

The implementation remains source-only:

- `methodPrompts/` owns Product Requirements semantics.
- The two new Product Requirements `SPEC_*` commands own intake and analysis procedure.
- `SPEC_analyzeFeature` owns selected-PRD-feature story materialization.
- `slashCommands/flows/` and companion commands own lifecycle integration.
- `slashCommands/tests/product_requirements_contract.sh` owns executable
  source-contract verification.

Project-root architecture, detail-design, PRD-instance files, generated
adapters, installers, skills, CLI code, and extension code are outside this
story's implementation boundary. Target projects may still create their own
PRD and design artifacts when invoking the implemented commands.

ONE-MORE-THING: ask developer if something not sure

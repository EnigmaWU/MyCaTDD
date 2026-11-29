# Slash Commands User Guide

Practical guide for developers and CodeAgents using `slashCommands/` to run CaTDD as repeatable SpecCoding workflows.

For WHAT this layer is and WHY it exists, read [README](README.md). This guide focuses on HOW to use it, WHO uses it, WHEN to choose it, and WHERE the assets live.

## Who

Use this guide if you are one of these readers:

- A developer who wants to run CaTDD through triggerable prompt commands instead of long manual chat prompts.
- A CodeAgent that needs portable command files and clear next-step flow order.
- A maintainer installing CaTDD into a Copilot target project or using the separate custom adapter installer.
- A tooling author wrapping portable CaTDD commands for another assistant or CLI.

## What

`slashCommands/` turns stable CaTDD method steps into small command files, ordered flows, and operational kits.

The source of method truth remains `methodPrompts/`. The slash-command layer only says how to invoke repeatable steps, what each step should read, what it should produce, what it must preserve, and which step should come next.

## When

Use `slashCommands/` when:

- You want structured SpecCoding instead of free-form VibeCoding.
- A CaTDD method step is stable enough to become a repeatable command.
- You want Copilot or another assistant using the portable command files to expose the same command intent.
- You are converting demo tests, designing skeletons, reviewing skeletons, selecting the next TC, implementing a TC, or reviewing an implementation.
- You are running the Px SpecFlow lifecycle from project context and work item to reviewed story completion.

Use `methodPrompts/` directly when you are still exploring method meaning or manually drafting one-off design ideas.

## Where

In this source repository, portable command assets live here:

```text
slashCommands/
  README.md
  README_ZH.md
  README_UserGuide.md
  README_UserGuide_ZH.md
  TEST_slashCommandTemplate.md
  flows/
  kits/
  commands/
```

In an installed target project, shared CaTDD assets live under `.catdd/`:

```text
.catdd/
  methodPrompts/
  slashCommands/
  spec/
```

Native adapter outputs live in tool-specific locations:

```text
.github/prompts/TEST_*.prompt.md
.github/prompts/SPEC_*.prompt.md
.github/prompts/HARNESS_*.prompt.md
```

## Why

The command layer reduces repeated prompting cost and keeps CodeAgent execution consistent without copying CaTDD method definitions into every tool adapter.

It also protects the method boundary: `methodPrompts` owns CaTDD meaning, `slashCommands` owns flow execution, and native wrappers stay thin and regenerable.

## How

Follow this workflow when using `slashCommands/`.

1. Read [README](README.md) for the WHAT/WHY layer contract.
2. Choose a flow or kit from the Flow and Kit Map below.
3. Read the flow or kit document to understand the command order, command families, and expected handoff.
4. If using a target project, install CaTDD with the Copilot installer or the separate custom adapter installer.
5. Trigger the generated native prompt wrapper, or paste the portable command file into your assistant.
6. Let the command update only the artifact it owns for that step.
7. Preserve US/AC/TC comments, category labels, priority gates, and TC status markers.
8. Continue with the next command named by the current command or flow document.

### Execution modes

- Both modes run the exact same lifecycle flow defined in `flows/Px-SpecFlow.md`.
- `manualMode` (default): Step-by-step interactive collaboration in chat. The assistant executes one slash command at a time, asks focused questions when intent, criteria, or safety is unclear, and pauses for developer confirmation before proceeding.
- `autonomousMode` (opt-in): Continuous headless / CLI execution (e.g. via `specCodeAgentCLI` or entry slash commands such as `SPEC_importIssue` or `SPEC_openUserStory` with `execution_mode: autonomousMode`).
- **Driver defaults**: a human chat session defaults to `manualMode`; a code agent or CLI runner that drives the flow, such as `specCodeAgentCLI`, defaults to `autonomousMode` inside the orientation boundary. The driver declares the mode explicitly and re-declares it whenever it hands control back to a human, so execution mode is never inferred from the environment.
- **Orientation Boundary**: `autonomousMode` is strictly supported **ONLY for `implementation-oriented` stories**. Requirements analysis and system architecture require human intent and must remain in interactive `manualMode`. If autonomous mode is triggered on non-implementation stories, the flow halts and forces `manualMode`.
- **Analysis Modes under manualMode**: During requirements analysis (`SPEC_analyzeIssue`, `SPEC_analyzeFeature`), `analysis_mode` allows choosing between interactive step-by-step dialogue (`BRAINSTORM`, default) and single-pass pipeline generation (`AUTONOMOUS`) to draft `todoUS` without intermediate conversational prompts.
- **Universal Stop Rule (ONE-MORE-THING)**: Across all modes, the agent **MUST STOP** whenever it meets `ONE-MORE-THING: ask developer if something not sure`. Autonomy never excuses guessing missing requirements, unconfirmed decisions, or ambiguous boundaries; hitting `ONE-MORE-THING` in autonomous mode immediately halts progression and requests developer input.
- **Discipline mode (SpecCoding vs VibeCoding)**: An open story normally follows SpecCoding, where the Flow decides the next `SPEC_doXYZ` step. When something is wrong but no gate or owning command can name it yet, [SPEC_whatsWrong](commands/Px-SpecFlow/SPEC_whatsWrong.md) freezes the Flow and switches a `manualMode` session into VibeCoding for free, method-guided investigation. Lane moves and team-artifact writes are frozen, `ONE-MORE-THING` stays binding, and exploratory edits remain unadopted until a `SPEC_*` step re-adopts them. Afterwards, findings route to their owning commands, `HARNESS_evolveHarness` with `evolution_mode=auto` keeps reusable tactics, and any `SPEC_doXYZ` (including `SPEC_whatsNextTask`) resumes SpecCoding. VibeCoding is never available in `autonomousMode`.

### PRD-backed feature work

For a multi-capability PRD, use `SPEC_importProductRequire` to capture the source and `SPEC_analyzeProductRequire` to create or evolve the living PRD root. The default is project-root `README_ProductRequirements.md`; `projectContext.md` may set `custom_prd_file` (takes precedence) or `custom_prd_dir`, where the root file is `README_ProductRequirements.md` and may link supporting files and subdirectories for progressive disclosure.

For a Horse or Elephant analysis, expect five closed-form elicitation modules covering objectives and actors, capabilities and boundaries, rules and data, hidden NFRs, and slicing and MVP scope. `DontCare` delegates to a recorded `projectContext.md` default; `DontKnow` creates a blocking Pink Question. The living PRD registers total `PRD-FEAT-*` Features and owned `PRD-EXP-*` Expectations with relevant 5W1H, records the ten-test requirements Quality Gateway, evidence spans, a Functionality and Invariant Index, 100% `PRD-TAIL-*` source-obligation conservation, a six-axis Hidden Assumption Sweep, and separate Expectations versus non-binding candidate interface contracts. PRD analysis updates this living document and does not create `todoUS` stories.

`SPEC_analyzeFeature` continues to accept the standalone `pending_feature` imported by `SPEC_importFeature`; it also accepts one selected `PRD-FEAT-*` through `prd_feature_id`. If both are supplied, `prd_feature_id` wins and the pending file remains untouched. Unknown or retired FEAT IDs are rejected before writes. The selected FEAT creates exactly one story with its relevant `PRD-EXP-*` evidence. `next_wave` and `reconcile_delta` update PRD state only. Use `SPEC_makePlan` to determine the resulting story's orientation and next lifecycle gate.

## Usage Example

Run these commands from the MyCaTDD repository root to install slash-command assets into a temporary Copilot-style target project:

```bash
TARGET_DIR="$(mktemp -d)"
scripts/installCaTDD.sh --targetDir "$TARGET_DIR" --targetCodeAgent Copilot --clean-prompts
test -f "$TARGET_DIR/.catdd/slashCommands/README_UserGuide.md"
test -f "$TARGET_DIR/.github/prompts/TEST_convertDemoToTypical.prompt.md"
echo "$TARGET_DIR"
```

Expected result:

- `.catdd/slashCommands/` contains the portable command source.
- `.catdd/methodPrompts/` contains the method source of truth.
- `.github/prompts/` contains Copilot-native thin wrappers generated from the portable commands.
- The printed temporary path can be inspected and then removed when no longer needed.

## Native Adapter Generation

The standard installer supports `ChatCopilotLocal` (aliases: `Copilot`, `GitHub/Copilot`), `ChatCopilotAgentHost`, and `Codex` (alias: `OpenAI/Codex`), generating native prompt or skill wrappers from portable `SPEC_*`, `TEST_*`, and `HARNESS_*` command files:

```bash
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent Copilot --clean-prompts
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent ChatCopilotAgentHost --clean-prompts
scripts/installCaTDD.sh --targetDir /path/to/project --targetCodeAgent Codex --clean-prompts
```

Use the separate custom adapter installer when you need its Continue-format prompt wrappers:

```bash
scripts/installCaTDD4Custom.sh --target /path/to/project --clean-prompts --yes
bash scripts/test_installCaTDD4Custom.sh
```

## SpecCoding Artifact Policy

UserGuide keeps this short. The detailed artifact policy is defined in [Px-SpecFlow flow](flows/Px-SpecFlow.md).

Quick rules:

- Team-shared lifecycle state lives under the `metaspec_root` declared in `projectContext.md`. New projects default to `.catdd/metaspec/`; `.agents/metaspec/` and legacy `.catdd/spec/` are supported alternatives.
- Commit the selected workspace's `doingUS/`, `suspendUS/`, `abortUS/`, and other lifecycle directories.
- Use `/HARNESS_migrateMetaspec` or the installer's explicit `--migrate-metaspec` option to move a sole legacy workspace. Normal installation refresh preserves `.catdd/spec/`.
- Team-shared `README*` SPEC docs live in the project root and should be committed.
- Local process trace stays gitignored as `WorkingProcessLog.md` in every supported workspace.
- `AGENTS.md` and its directory overrides are recorded by `SPEC_initProjectContext` and reconciled by `SPEC_updateProjectContext`. Ownership follows the region: the CaTDD-managed markers belong to CaTDD and are regenerable, everything else belongs to the project and is never rewritten. A file that existed before CaTDD is followed; one CaTDD created is mastered. `AGENTS.md` owns operating conventions only, never method semantics, gates, or project facts. Installer-generated adapters such as `.github/instructions/catdd.instructions.md` are rewritten wholesale and stay out of this model.
- If policy details and this guide ever diverge, follow [Px-SpecFlow flow](flows/Px-SpecFlow.md) as the source of detailed lifecycle rules.

## Flow and Kit Map

| Flow or kit | Purpose | Start here |
| --- | --- | --- |
| Px SpecFlow | Drive SpecCoding from project context and work item to reviewed, committed story | [Px-SpecFlow flow](flows/Px-SpecFlow.md) |
| Px HarnessKits | Run Harness Engineering tool-point commands for CaTDD source, adapter, execution, diagnostic, and patch-back maintenance | [Px-HarnessKits kit](kits/Px-HarnessKits.md) |
| Px StatusKits | Ask where UT, SPEC, or HARNESS work stands right now, read-only, and get one next command | [Px-StatusKits kit](kits/Px-StatusKits.md) |
| P0 FuncTestsFlow | Convert or design functional test skeletons, then implement TC-by-TC | [P0-FuncTestsFlow](flows/P0-FuncTestsFlow.md) |
| P1 DesignTestsFlow | Extend stable functional coverage into design-gated State, Capability, and Concurrency skeletons | [P1-DesignTestsFlow](flows/P1-DesignTestsFlow.md) |
| P2 QualityTestsFlow | Extend stable behavior into Performance, Robust, Compatibility, and Configuration | [P2-QualityTestsFlow](flows/P2-QualityTestsFlow.md) |

## Command Map

Key commands only. For full flow- or kit-specific command maps, use [Px-SpecFlow commands](commands/Px-SpecFlow/README.md), [Px-HarnessKits commands](commands/Px-HarnessKits/README.md), [Px-StatusKits commands](commands/Px-StatusKits/README.md), [P0-FuncTestsFlow](flows/P0-FuncTestsFlow.md), [P1-DesignTestsFlow](flows/P1-DesignTestsFlow.md), and [P2-QualityTestsFlow](flows/P2-QualityTestsFlow.md).

| Developer need | Command template |
| --- | --- |
| Create or revise a portable SPEC slash command | [SPEC_slashCommandTemplate](SPEC_slashCommandTemplate.md) |
| Create or revise a portable TEST slash command | [TEST_slashCommandTemplate](TEST_slashCommandTemplate.md) |
| Drive a full SpecCoding lifecycle | [Px-SpecFlow commands](commands/Px-SpecFlow/README.md) |
| Patch installed CaTDD improvements back to the source repo | [HARNESS_patchCaTDDSource](commands/Px-HarnessKits/HARNESS_patchCaTDDSource.md) |
| Verify a CaTDD installation before trusting target-project commands | [HARNESS_verifyInstallation](commands/Px-HarnessKits/HARNESS_verifyInstallation.md) |
| Diagnose a failed or misworking CaTDD installation | [HARNESS_diagnoseInstallation](commands/Px-HarnessKits/HARNESS_diagnoseInstallation.md) |
| Diagnose project correctness, consistency, and SpecCoding drift | [HARNESS_diagnoseProject](commands/Px-HarnessKits/HARNESS_diagnoseProject.md) |
| Capture session context before starting a new task session | [HARNESS_newTaskSession](commands/Px-HarnessKits/HARNESS_newTaskSession.md) |
| Learn and evolve after a meaningful verified success or repeated harness evidence | [HARNESS_evolveHarness](commands/Px-HarnessKits/HARNESS_evolveHarness.md) with `evolution_mode=auto` |
| Tell me what SpecCoding task to do next | [SPEC_whatsNextTask](commands/Px-SpecFlow/SPEC_whatsNextTask.md) |
| Tell me the current SpecCoding status across every `.catdd/metaspec/` lane, with a Level-0…Level-5 maturity grade | [SPEC_showMeStatus](commands/Px-StatusKits/SPEC_showMeStatus.md) |
| Tell me the current unit-test status and the next UT command, with a Level-0…Level-5 completeness grade | [TEST_showMeStatus](commands/Px-StatusKits/TEST_showMeStatus.md) |
| Tell me the current harness and installation status, with a Level-0…Level-5 integrity grade | [HARNESS_showMeStatus](commands/Px-StatusKits/HARNESS_showMeStatus.md) |
| Ask what is wrong and switch into a VibeCoding investigation | [SPEC_whatsWrong](commands/Px-SpecFlow/SPEC_whatsWrong.md) |
| Create checkbox TASKs and choose the next SPEC step for an opened user story | [SPEC_makePlan](commands/Px-SpecFlow/SPEC_makePlan.md) |
| Synchronize `[ ]`/`[x]` status and progressively refine the story TASKs plan across phase transitions or drift checkpoints | [SPEC_updateMadePlan](commands/Px-SpecFlow/SPEC_updateMadePlan.md) |
| Import an existing structured User Story or AC slice | [SPEC_importUserStory](commands/Px-SpecFlow/SPEC_importUserStory.md) |
| Convert demo tests into CaTDD Typical skeleton | [TEST_convertDemoToTypical](commands/P0-FuncTestsFlow/TEST_convertDemoToTypical.md) |
| Design a full P0 Functional skeleton set | [TEST_designFuncTestsSkeleton](commands/P0-FuncTestsFlow/TEST_designFuncTestsSkeleton.md) |
| Design a Typical skeleton | [TEST_designTypicalSkeleton](commands/P0-FuncTestsFlow/TEST_designTypicalSkeleton.md) |
| Design an Edge skeleton | [TEST_designEdgeSkeleton](commands/P0-FuncTestsFlow/TEST_designEdgeSkeleton.md) |
| Design a Misuse skeleton | [TEST_designMisuseSkeleton](commands/P0-FuncTestsFlow/TEST_designMisuseSkeleton.md) |
| Design a Fault skeleton | [TEST_designFaultSkeleton](commands/P0-FuncTestsFlow/TEST_designFaultSkeleton.md) |
| Review a P0 Functional skeleton set | [TEST_reviewFuncTestsSkeleton](commands/P0-FuncTestsFlow/TEST_reviewFuncTestsSkeleton.md) |
| Design a State skeleton from `README_StateDesign.md` or `README_ArchDesign.md` | [TEST_designStateSkeleton](commands/P1-DesignTestsFlow/TEST_designStateSkeleton.md) |
| Design a Capability skeleton from `README_DetailDesign.md` | [TEST_designCapabilitySkeleton](commands/P1-DesignTestsFlow/TEST_designCapabilitySkeleton.md) |
| Design a Concurrency skeleton from `README_ResourceDesign.md` | [TEST_designConcurrencySkeleton](commands/P1-DesignTestsFlow/TEST_designConcurrencySkeleton.md) |
| Review P1 Design skeletons | [TEST_reviewDesignTestsSkeleton](commands/P1-DesignTestsFlow/TEST_reviewDesignTestsSkeleton.md) |
| Design a Performance skeleton from `README_PerfDesign.md` | [TEST_designPerformanceSkeleton](commands/P2-QualityTestsFlow/TEST_designPerformanceSkeleton.md) |
| Design a Robust skeleton from `README_ErrorDesign.md` | [TEST_designRobustSkeleton](commands/P2-QualityTestsFlow/TEST_designRobustSkeleton.md) |
| Design a Compatibility skeleton from `README_CompatDesign.md` | [TEST_designCompatibilitySkeleton](commands/P2-QualityTestsFlow/TEST_designCompatibilitySkeleton.md) |
| Design a Configuration skeleton from `README_DetailDesign.md` | [TEST_designConfigurationSkeleton](commands/P2-QualityTestsFlow/TEST_designConfigurationSkeleton.md) |
| Design a Security skeleton from `README_SecurityDesign.md` | [TEST_designSecuritySkeleton](commands/P2-QualityTestsFlow/TEST_designSecuritySkeleton.md) |
| Review P2 Quality skeletons | [TEST_reviewQualityTestsSkeleton](commands/P2-QualityTestsFlow/TEST_reviewQualityTestsSkeleton.md) |
| Select the next test case from existing skeletons | [TEST_tellMeNextImplTest](commands/P0-FuncTestsFlow/TEST_tellMeNextImplTest.md) |
| Implement the selected test case | [TEST_implTestCase](commands/P0-FuncTestsFlow/TEST_implTestCase.md) |
| Review the implemented test case | [TEST_reviewImplTestCase](commands/P0-FuncTestsFlow/TEST_reviewImplTestCase.md) |
| Review story-scoped implemented unit tests | [SPEC_reviewImplTests](commands/Px-SpecFlow/SPEC_reviewImplTests.md) |
| Refactor one GREEN test case without behavior change | [TEST_refactTestCase](commands/P0-FuncTestsFlow/TEST_refactTestCase.md) |
| Orchestrate story-scoped unit-test refactor | [SPEC_refactTests](commands/Px-SpecFlow/SPEC_refactTests.md) |
| Commit the intake/analysis span before opening a story | [SPEC_commitPreStoryWorks](commands/Px-SpecFlow/SPEC_commitPreStoryWorks.md) |
| Commit one verified lifecycle step inside a story span | [SPEC_commitStepWorks](commands/Px-SpecFlow/SPEC_commitStepWorks.md) |
| Commit the whole open-to-close story span as the just-done commit | [SPEC_commitStoryWorks](commands/Px-SpecFlow/SPEC_commitStoryWorks.md) |
| Generate a general commit message from staged or recently modified files | [SPEC_commitWorks](commands/Px-SpecFlow/SPEC_commitWorks.md) |

## Quality Checklist

Before calling a slash-command change complete, verify:

- Portable command files still point to `methodPrompts` as the method source of truth.
- Generated native wrappers are thin and regenerable.
- `HARNESS_*` commands stay operational and do not move SpecFlow lifecycle state unless explicitly invoked by a `SPEC_*` command.
- Flow order names the next command clearly.
- Commands preserve US/AC/TC traceability and TC status markers.
- P0/P1/P2 naming stays aligned with `methodPrompts`.
- Shared SpecCoding artifacts are separated from local work-in-progress state.

## Next Step

For method meaning, return to `methodPrompts/README_UserGuide.md` and `methodPrompts/CaTDD_methodPrompt.md`.

For execution, choose a flow or kit from the Flow and Kit Map and run the matching native wrapper or portable command file.

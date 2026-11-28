# SPEC_whatsNextTask

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow [Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Use `projectContext.md` to declare or retrieve `metaspec_root`; supported roots are `.catdd/metaspec`, `.agents/metaspec`, and legacy `.catdd/spec`.

## Purpose

Recommend the next SpecCoding task when a developer is new to the flow or resuming paused work.

## CoT Pattern

**ToT** — Tree of Thoughts. This command must inspect all current lifecycle artifacts, generate the candidate next commands that could advance the work, evaluate each against the SpecFlow lifecycle rules and artifact state, and select exactly one recommendation. Multiple next-step paths may be valid simultaneously; ToT allows the assistant to reason over them before committing to one.

### ToT Execution

1. **Generate** — Inventory every `<metaspec_root>/` lane that is non-empty and list the command each lane could justify (including `SPEC_updateMadePlan` when an active `*-UserStory-Tasks.md` has stale `[ ]`/`[x]` status or coarse tasks after a phase transition). Produce at least two candidates whenever more than one lane has content.
2. **Evaluate** — For each candidate, name the artifact that proves it is runnable now. A candidate whose required input is missing or inconsistent is rejected, not deferred.
3. **Select** — Choose the candidate that advances the furthest-along work without skipping a gate (routing to `SPEC_updateMadePlan` first if the active story's task plan is out of date with completed gates or needs slice breakdown before implementation). Never select a closing or destructive step on inconsistent state — stop and ask instead.
4. **Execute** — Report exactly one command, its rationale, and the inputs to prepare.
5. **Verify** — Confirm no earlier required gate was skipped. If one was, return to **Select**.

### Worked Example

A developer returns to a repository mid-flow:

```text
/SPEC_whatsNextTask
projectContext_file: <metaspec_root>/projectContext.md
```

Expected result:

- **Generate**: `pendingNews/` has 1 issue → `SPEC_analyzeIssue`. `doingUS/` has 1 story → `SPEC_whatsNextTask` on its tasks file. `suspendUS/` has 1 story → `SPEC_resumeUserStory`. Three candidates.
- **Evaluate**: `SPEC_analyzeIssue` is runnable but starts *new* work. The `doingUS` story's tasks file shows detail design reviewed and TC-002 unimplemented → `SPEC_implTests` runnable. The suspended story's `resume_ref` branch no longer exists → rejected, not deferred.
- **Select**: `SPEC_implTests` — it advances the furthest-along work rather than opening a new front.
- **Verify**: skeleton review passed and product code has not been written → no gate skipped → selection stands.
- Reported: `SPEC_implTests`, plus a note that the suspended story needs a new `resume_ref` before it can move.

## Inputs

- `projectContext_file`: optional `<metaspec_root>/projectContext.md`.
- `pending_news_files`: optional `<metaspec_root>/pendingNews/*.md`.
- `todo_user_story_files`: optional `<metaspec_root>/todoUS/*-UserStory.md`.
- `doing_user_story_files`: optional `<metaspec_root>/doingUS/*-UserStory.md`.
- `suspended_user_story_files`: optional `<metaspec_root>/suspendUS/*-UserStory.md`.
- `done_user_story_files`: optional `<metaspec_root>/doneUS/*-UserStory.md`.
- `working_log`: optional `<metaspec_root>/WorkingProcessLog.md`.
- `execution_mode`: optional `manualMode | autonomousMode` (default: `manualMode`). When `autonomousMode` is requested, verify the active story's orientation in `*-UserStory-Tasks.md`. Autonomous execution is strictly supported only for implementation-oriented stories; if orientation is intent-clearing, requirement-oriented, or design-oriented, recommend manualMode.

## Method References

- [Px-SpecFlow flow](../../flows/Px-SpecFlow.md)
- [methodPrompts README](../../../methodPrompts/README.md)

## Output Contract

- Exactly one recommended next command based on current SpecCoding artifacts.
- A short rationale describing current lifecycle stage and why this command is next.
- Execution mode applied and orientation guard status (reporting whether autonomousMode can proceed or manualMode is required).
- Required input artifacts to prepare before running the recommended command.
- If no reliable recommendation is possible, explicit blockers and questions for the developer.

## Conflict Guard

When a configured living Product Requirements root exists, include PRD open
issues, waiting waves, and selected-feature state when deriving the next task.
In non-PRD repositories, `README_ProductRequirements.md` remains optional and
`README_UserStories.md`-only workflows continue to work.

Do not invent missing story or design state. If required artifacts are missing or inconsistent, stop and ask the developer before selecting a destructive or closing step.

ONE-MORE-THING: ask developer if something not sure

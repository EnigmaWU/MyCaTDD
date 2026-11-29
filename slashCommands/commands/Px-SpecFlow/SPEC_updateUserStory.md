# SPEC_updateUserStory

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow [Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Use `projectContext.md` to declare or retrieve `metaspec_root`; supported roots are `.catdd/metaspec`, `.agents/metaspec`, and legacy `.catdd/spec`.

## Purpose

Update requirement-oriented story artifacts for an active story by revising project-root `README_UserStories.md` (TODO/DONE + AC trace/status ledger) and paired `README_UserGuide.md` before design or implementation proceeds. Module or submodule `README_UserStory.md` may also be updated when the project uses module-local requirement docs.

## CoT Pattern

**ReACT** -- Reasoning + Acting. This command must inspect the active story and current requirement docs, apply the minimum requirement-level updates needed for consistency and traceability, and verify that story IDs and usage guidance stay aligned without drifting into architecture or detail design decisions.

### ReACT Execution

Repeat within `max_rework_attempts`; each pass must show changed evidence.

1. **Thought** — Compare the active story against `README_UserStories.md` and the paired `README_UserGuide.md`. List only the requirement-level deltas. Classify anything that is really an architecture or design decision and exclude it here.
2. **Action** — Apply the minimum edits: ledger TODO/DONE state, AC trace/status, usage guidance, and module `README_UserStory.md` when module-local docs are used. Preserve IDs when meaning is unchanged; an approved materially different AC gets a new qualified ID and explicit supersession trace.
3. **Observation** — Verify stable and superseded IDs follow [Project-Wide Traceability IDs](../../../methodPrompts/CaTDD_methodPrompt-testStructure.md#project-wide-traceability-ids), the ledger matches the story file, and the user guide describes the same behavior the ACs assert. Silent ID reuse, a ledger/story mismatch, or new product scope beyond story intent returns to **Thought**.
4. **Stop** — Exit when requirement docs are consistent. Report the requirement-update checklist and `next_command = SPEC_reviewUserStory`; this gate is never skipped.

### Worked Example

Acting on a review finding that AC-04 was untestable:

```text
/SPEC_updateUserStory
doing_user_story: <metaspec_root>/doingUS/20260904-payment-retry-UserStory.md
project_user_stories_doc: README_UserStories.md
update_scope: AC-04
```

Expected result:

- **Thought**: two deltas — `US-07-AC-04` is unmeasurable, and the ledger marks it `DONE` while the story still lists it open. A third candidate change ("switch to a token-bucket retry") is a design decision → excluded.
- **Action**: the developer confirms a new p95 bound; the materially changed criterion becomes `US-07-AC-05`, the original is marked superseded with its history preserved, and the ledger and user guide are updated to match.
- **Observation**: the new criterion has a distinct ID and a link to `US-07-AC-04`; the ledger and guide agree with the confirmed bound → consistent.
- **Stop**: checklist reports 1 AC reworded, 1 ledger fix, 1 guide alignment; `next_command = SPEC_reviewUserStory`.

## Inputs

- `doing_user_story`: active story under `<metaspec_root>/doingUS/`.
- `project_user_stories_doc`: project-root `README_UserStories.md` to update as the authoritative TODO/DONE and AC ledger.
- `project_ubilang_doc`: optional project-root `README_UbiLang.md` (seeded from `slashCommands/templates/README_UbiLangTemplate.md`) to synchronize newly introduced or revised domain terms (`EPIC I2.1`) and verify controlled modal wording (`MUST`, `MUST NOT`, `SHOULD`, `MAY`, `EPIC E1.4`).
- `module_user_story_doc`: optional module or submodule `README_UserStory.md` to update when module-local requirement docs are used.
- `module_user_guide_doc`: paired module or submodule `README_UserGuide.md` to align with the updated user story.
- `update_scope`: optional scope hint such as specific `US-*` or `AC-*` IDs.
- `projectContext_file`: optional project context.
- `max_rework_attempts`: optional maximum number of requirement rework attempts in the `SPEC_updateUserStory -> SPEC_reviewUserStory` cycle. Default: `3`.

## Method References

- [Px-SpecFlow flow](../../flows/Px-SpecFlow.md)
- [methodPrompts README](../../../methodPrompts/README.md)

## Output Contract

- Updated project-root `README_UbiLang.md` when the story introduces or revises domain terminology, and AC outcomes normalized to controlled modal vocabulary (`MUST` / `MUST NOT` for mandatory acceptance outcomes, `SHOULD` with exception rules, `MAY` for optional behavior).
- Updated CaTDD-AC statements preserving `From / Given / When / Then / Counter`. If `From` has neither a source-backed Example nor Rule, stop with `AskWhy` and save the human answer as `Example (AskWhy)` or `Rule (AskWhy)`; never silently invent provenance.
- Updated project-root `README_UserStories.md` with requirement-level revisions, TODO/DONE state synchronization, and stable US/AC trace IDs.
- Preserved historical AC identities and explicit lineage for any approved materially changed AC; propagate the resulting qualified IDs into downstream trace references.
- Updated module or submodule `README_UserStory.md` when module-local requirement docs are used.
- Updated paired `README_UserGuide.md` aligned to the revised requirement intent and usage behavior.
- Explicit trace links from the active doing story to updated requirement docs.
- Requirement-update checklist describing what changed and what remains open.
- Next recommended command is `SPEC_reviewUserStory`.

## Loop Guard

This update runs inside the `SPEC_updateUserStory -> SPEC_reviewUserStory` rework cycle, bounded by `max_rework_attempts` (default `3`). Stop on resolved findings, exhausted attempts, or repeated no-progress evidence; on stop, preserve the latest evidence and route to `SPEC_abortUserStory` or `ASK`, never a third silent retry.

## Conflict Guard

When a configured living Product Requirements root is present, consume its
stable `PRD-FEAT-*` and `PRD-EXP-*` trace. In non-PRD repositories,
`README_ProductRequirements.md` remains optional and `README_UserStories.md`-only
flows MUST continue to work.

Resolve and preserve StoryIdAlias and CreatedAt through the project registry. New AC IDs use the alias and current CaTDD category as their prefix; materially revised ACs need new stable child tokens and explicit supersession. Do not rename accepted IDs or TP ownership merely because the story text, title, or file moved.

Do not invent new product scope outside the active story intent.
Do not update `README_UserStories.md` for a story whose ledger state is SUSPENDED; require `SPEC_resumeUserStory` first to resume before updating.
Do not move this step into architecture or detail-design decisions; route those to design-oriented commands.
Do not skip `SPEC_reviewUserStory` after updating requirement artifacts.

ONE-MORE-THING: ask developer if something not sure

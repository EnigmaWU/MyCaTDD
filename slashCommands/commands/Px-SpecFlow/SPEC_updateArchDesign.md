# SPEC_updateArchDesign

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow [Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Use `projectContext.md` to declare or retrieve `metaspec_root`; supported roots are `.catdd/metaspec`, `.agents/metaspec`, and legacy `.catdd/spec`.

## Purpose

Revise high-level architecture design after architecture review feedback, story-level feedback, or quality failure.

## CoT Pattern

**ReACT** — Reasoning + Acting. This command must inspect architecture-review findings and existing architecture artifacts, reason about the minimum architecture change needed to address the finding without masking it, apply the revision across affected view-set selection rationale, inline or `linked-file` View Packets (preserving `README_ArchDesign.md` as authoritative master index), `N/A because <reason>` / `TBD by <owner/date or milestone>` placeholder discipline, unified/pairwise cross-view element correspondence, non-duplicated authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` links, and `## Architecture Documentation Roadmap` (flagging `README.md` `## SPEC Docs` sync if top-level SPEC docs changed), and verify that traceability and architecture boundaries remain explicit. If the feedback introduces truly new product intent, route to a new work item instead of silently expanding scope.

### ReACT Execution

Repeat within `max_rework_attempts`; each pass must show changed evidence.

1. **Thought** — Read each item in `review_feedback` and decide whether it is an architecture defect (fix here) or new product intent (route out, do not absorb).
2. **Action** — Apply the smallest architecture change that resolves the defect. Update affected view-set selection rationale, inline or `linked-file` View Packets (keeping `README_ArchDesign.md` master-index links intact and each 8-element packet complete), placeholder markers (`N/A because <reason>` / `TBD by <owner/date or milestone>`), unified or supplementary pairwise cross-view correspondence tables, authoritative links to `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` (removing any duplicated detail), `## Architecture Documentation Roadmap` (flagging `README.md` `## SPEC Docs` sync when top-level SPEC docs change), module/consuming-system context, and tradeoff notes; revise `README_ArchVerifyDesign.md` when the finding changes verification topology, the level-and-boundary map, target runtime environments, doubles, or evidence ownership.
3. **Observation** — Check the feedback checklist: every finding must be marked addressed, deferred, or still open, with no silent blank cells, bare `TBD`s, broken master-index links, or duplicated DetailDesign specs left behind. A finding silently dropped, or a fix that widens scope beyond the story, returns to **Thought**.
4. **Stop** — Exit when the checklist is complete. Report `next_command = SPEC_reviewArchDesign`; this gate is never bypassed.

### Worked Example

Architecture review returned two findings:

```text
/SPEC_updateArchDesign
doing_user_story: <metaspec_root>/doingUS/20260904-multi-gateway-UserStory.md
arch_design: README_ArchDesign.md
review_feedback: |
  F1: gateway adapters depend directly on the auth module, violating the port boundary
  F2: no view shows what happens when two gateways are enabled at once
```

Expected result:

- **Thought**: F1 is an architecture defect → fix here. F2 is also a defect (missing runtime view), not new intent → fix here. Neither introduces new product scope.
- **Action**: F1 — auth access moved behind the existing port; F2 — runtime execution view added for the dual-gateway case.
- **Observation**: a first attempt at F1 also introduced a new caching layer, which is beyond the finding → scope creep → back to **Thought** → caching dropped and recorded as a follow-up candidate.
- **Stop**: checklist shows F1 addressed, F2 addressed, caching deferred. Reported `next_command = SPEC_reviewArchDesign`.

## Inputs

- `doing_user_story`: active story under `<metaspec_root>/doingUS/`.
- `arch_design`: project-root `README_ArchDesign.md` (and optional mirror) to update.
- `readme_ubilang`: optional project-root `README_UbiLang.md` to revise when architecture review feedback resolves synonym drift (`EPIC I2.1`) or refines bounded-context terminology (`EPIC E1.3 / E1.4`).
- `arch_verify_design`: optional project-root `README_ArchVerifyDesign.md` to revise when the finding changes verification topology, the level-and-boundary map, target runtime environments, doubles, or evidence/equipment ownership.
- `projectContext_file`: current project context.
- `review_feedback`: findings from architecture review or upstream story-quality feedback.
- `reference_docs`: optional related architecture notes, ADRs, usage/error/resource/state/perf/compat/diagnosis docs affected by the architecture revision.
- `max_rework_attempts`: optional maximum number of architecture rework attempts in the `SPEC_updateArchDesign -> SPEC_reviewArchDesign` cycle. Default: `3`.

## Method References

- [Px-SpecFlow flow](../../flows/Px-SpecFlow.md)
- [methodPrompts README](../../../methodPrompts/README.md)

## Output Contract

- Updated architecture design in `README_ArchDesign.md` (plus any affected `linked-file` view-packet files and optional mirror when present), keeping `README_ArchDesign.md` as the authoritative master index.
- Updated view-set selection rationale, affected inline or `linked-file` 8-element View Packets, `N/A because <reason>` / `TBD by <owner/date or milestone>` placeholder markers, unified or supplementary pairwise cross-view correspondence tables, non-duplicated authoritative links to `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md`, and `## Architecture Documentation Roadmap` (noting whether project-root `README.md` `## SPEC Docs` needs synchronization).
- Updated `README_ArchVerifyDesign.md` when the revision changes verification topology, environments, doubles, promoted TP IDs, or evidence ownership; first-time creation uses `slashCommands/templates/README_ArchVerifyDesignTemplate.md`.
- Updated architecture decisions, boundaries, dependencies, and tradeoff notes tied to the review feedback.
- Updated module-context and consuming-system context sections when the revision affects module responsibilities, interfaces, or integration boundaries.
- Architecture-feedback checklist showing what was addressed, deferred, or still open.
- Remaining risks and next recommended command.
- Next recommended command after any update is `SPEC_reviewArchDesign` so revised architecture is always re-gated before detailed design or downstream steps.

## Loop Guard

This update runs inside the `SPEC_updateArchDesign -> SPEC_reviewArchDesign` rework cycle, bounded by `max_rework_attempts` (default `3`). Stop on resolved findings, exhausted attempts, or repeated no-progress evidence; on stop, preserve the latest evidence and route to `SPEC_abortUserStory` or `ASK`, never a third silent retry.

## Conflict Guard

Preserve StoryIdAlias and original IDs when updating promoted TP references. Keep authoritative TP definitions and AC ownership in detailed verification design; route a required TP-definition change to `SPEC_updateDetailDesign` instead of maintaining an architecture-side copy.
Keep interface schemas, state tables, and behavior detail linked to authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` docs rather than duplicating them inside View Packets, and preserve `README_ArchDesign.md` master-index parity for every `linked-file` View Packet.

Do not hide unresolved architecture quality failures. Keep them visible until `SPEC_reviewArchDesign` passes.
Never bypass `SPEC_reviewArchDesign` after this update step.

ONE-MORE-THING: ask developer if something not sure

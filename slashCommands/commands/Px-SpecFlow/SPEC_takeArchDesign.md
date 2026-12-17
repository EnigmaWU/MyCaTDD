# SPEC_takeArchDesign

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow [Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Use `projectContext.md` to declare or retrieve `metaspec_root`; supported roots are `.catdd/metaspec`, `.agents/metaspec`, and legacy `.catdd/spec`.

## Purpose

Create or update high-level architecture design for the architecture-changing active user story, defining module-context architecture and consuming-system context, architecture views, architecture-oriented SPEC surface coverage, component decomposition, module boundaries, dependencies, data flows, and key technical trade-offs before detailed class or API design begins.

Model guidance: use a SOTA reasoning-capable LLM for this command (for example, GPT-5.5-xHigh) because architecture design requires deep thinking across competing constraints and complex trade-off analysis.

## CoT Pattern

**ReACT** — Reasoning + Acting. This command must inspect the architecture-changing active user story, requirements (e.g. `README_UserStory.md` / `doingUS/`), and project context, reason about the structural decomposition and adapter boundaries, draft or update the project-root `README_ArchDesign.md`, and verify that component structures are traceable to requirements and fit the project guidelines before finalizing. Drive view authoring from stakeholder concerns using `## View-Set Selection and Packaging` (`### Candidate View-Set Comparison` comparing C4 as `Recommended starter` for ordinary software-centric systems against non-C4 options — Views & Beyond, Rozanski & Woods, Kruchten 4+1, and Embedded / Digital-Media Pipeline-Hardware-RTOS — and `### Stakeholder-Concern-View Candidate Matrix` recording depth `none / overview / moderate / detailed`, packaging `inline / linked-file`, and `N/A because <reason>` for excluded views). Package every selected view as an 8-element View Packet (inline by default, or `linked-file` when advisory complexity heuristics trigger while keeping `README_ArchDesign.md` as the authoritative master index), enforce `N/A because <reason>` / `TBD by <owner/date or milestone>` placeholder discipline, link authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_ErrorDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` surfaces instead of duplicating them, maintain `## Cross-View Element Correspondence` (+ optional pairwise tables), and populate `## Architecture Documentation Roadmap` aligned with `README.md` `## SPEC Docs`. Also declare how Px-SpecFlow architecture-oriented surfaces (`README_UbiLang.md`, `README_UsageDesign.md`, `README_ErrorDesign.md`, `README_ResourceDesign.md`, `README_PerfDesign.md`, `README_CompatDesign.md`, `README_DiagnosisDesign.md`, `README_ArchVerifyDesign.md`, and relevant state design sources) are covered, delegated, deferred, or marked `N/A because ...`. When the architecture document already contains earlier architectural work, update its traceability to distinguish baseline architecture stories from the current architecture-changing update story instead of replacing everything with the newest opened story. For embedded software or digital video/audio domain work, add hardware boundaries, RTOS task structures, media pipelines, and synchronization boundaries to the architecture design.

### ReACT Execution

Repeat until view-set selection, every selected 8-element View Packet, cross-view correspondence, roadmap navigation, and SPEC surface coverage all hold.

1. **Thought** — Read `doing_user_story`, `projectContext_file`, and any existing `README_ArchDesign.md`. Identify which structural decisions the story actually forces, which existing architecture it merely consumes, and which candidate view set (C4 starter or justified non-C4 view set such as Views & Beyond, Rozanski & Woods, Kruchten 4+1, or Embedded / Digital-Media Pipeline-Hardware-RTOS) best fits the domain and stakeholder concerns.
2. **Action** — Draft or update `README_ArchDesign.md` from `README_ArchDesignTemplate.md`: `## When, Where, and Why`, `## Architecture Documentation Roadmap`, module context, consuming-system context, `## View-Set Selection and Packaging` (5-view-set comparison + Stakeholder-Concern-View Candidate Matrix with depth `none / overview / moderate / detailed`, packaging `inline / linked-file`, and `N/A because <reason>` exclusions), view-set-neutral 8-element View Packets (inline by default, or linked external view-packet files indexed from `README_ArchDesign.md` as master index), `## Cross-View Element Correspondence` (+ optional pairwise tables), SPEC surface coverage, and Key Decisions. Enforce `N/A because <reason>` for omissions and `TBD by <owner/date or milestone>` for unknowns, and link interface/behavior detail to authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_ErrorDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` surfaces without duplicating them. When the story changes verification topology, the level-and-boundary map, the target runtime environment, peer/dependency doubles, or evidence and equipment ownership, create or update `README_ArchVerifyDesign.md` from `README_ArchVerifyDesignTemplate.md` and promote the affected `SysTesting`/`UserTesting` TP IDs from `README_DetailVerifyDesign.md`; if that detail design does not exist yet, record a QUESTION instead of inventing obligations. Apply the Skill Integration Policy, falling back to the Builtin Skill Checklist when skills are unavailable.
3. **Observation** — Check the draft:
   - A candidate view set was mandated (e.g. hardcoded C4) without stakeholder/concern selection, or a candidate view lacks depth (`none / overview / moderate / detailed`) or `N/A because <reason>` exclusion rationale → back to **Action**.
   - Any selected View Packet omits one of the 8 elements (especially `Notation Key` or `Element and Relationship Catalog`), leaves blank cells or bare `TBD` instead of `N/A because ...` / `TBD by <owner/date or milestone>`, breaks `README_ArchDesign.md` master-index links for `linked-file` packets, or duplicates `README_DetailDesign.md` interface/behavior specs instead of linking → back to **Action**.
   - Multi-view elements lack entries in `## Cross-View Element Correspondence`, or `## Architecture Documentation Roadmap` omits reader-role routing → back to **Action**.
   - A component traces to no requirement, or a requirement reaches no component → back to **Thought**.
   - An unrelated opened story was recorded as an architecture trace owner when it only consumes the architecture → back to **Action** to correct the traceability.
   - Fewer than three measurable quality scenarios, or no recorded tradeoffs → back to **Action**.
4. **Stop** — Exit when view selection, 8-element view packets, correspondence, roadmap, coverage, and traceability all hold. Report `next_command = SPEC_reviewArchDesign`. Detailed design, tests, and code do not start here.

For embedded or digital video/audio work, step 2 must also place hardware boundaries, RTOS task structures, media pipelines, buffer topologies, and sample-format parameters (and may select the Embedded / Digital-Media Pipeline-Hardware-RTOS view set without forcing C4).

### Worked Example

A story introduces a pluggable payment gateway:

```text
/SPEC_takeArchDesign
doing_user_story: <metaspec_root>/doingUS/20260904-multi-gateway-UserStory.md
readme_arch_design: README_ArchDesign.md
readme_arch_template: slashCommands/templates/README_ArchDesignTemplate.md
```

Expected result — two passes:

- **Thought**: the story forces a new adapter boundary (gateway port + per-provider adapters). It only *consumes* the existing auth architecture — so auth is not re-traced to this story. Because this is an ordinary software-centric backend service, `C4` (`Recommended starter`) is selected from `### Candidate View-Set Comparison` with depth recorded per stakeholder concern.
- **Action**: drafted module context, consuming-system context, Stakeholder-Concern-View Candidate Matrix, inline 8-element View Packets (with explicit `Notation Key`, `Element and Relationship Catalog`, and links to `README_DetailDesign.md`), Unified Cross-View Correspondence Table, `## Architecture Documentation Roadmap`, and 3 quality scenarios in `Source, Stimulus, Environment, Response, Response Measure` form.
- **Observation**: Deployment View Packet was omitted without `N/A because ...`, Variability Guide was left blank, and `README_CompatDesign.md` coverage was undeclared → back to **Action**.
- **Action (pass 2)**: added Deployment View Packet (`inline`), recorded `N/A because single static provider config in v1` for Variability Guide, declared compatibility *delegated* to `SPEC_takeDetailDesign`, updated correspondence & roadmap rows, and recorded two sensitivity points and two tradeoff points.
- **Observation**: every component traces to an AC, all 8 View Packet elements and correspondence rows hold, and no unrelated story is claimed as trace owner → **Stop**.
- Reported: `next_command = SPEC_reviewArchDesign`.

## Inputs

- `doing_user_story`: active story under `<metaspec_root>/doingUS/` that creates or changes architecture decisions, architecture boundaries, deployment/runtime strategy, or architecture-oriented SPEC surfaces.
- `projectContext_file`: current project context.
- `architecture_scope`: optional `product | verification_only`, default
  `product`.
- `readme_arch_design`: project-root `README_ArchDesign.md` to create or update.
- `readme_arch_template`: matching template under `slashCommands/templates/README_ArchDesignTemplate.md`.
- `readme_ubilang`: optional project-root `README_UbiLang.md` (seeded from `slashCommands/templates/README_UbiLangTemplate.md`) to create or update when the architecture defines or changes bounded-context ubiquitous language (`EPIC I2.1`) or normative domain terms (`EPIC E1.4`).
- `arch_verify_design`: optional project-root `README_ArchVerifyDesign.md` to create or update when the story changes verification topology, the level-and-boundary map, target runtime environments, peer/dependency doubles, or evidence/equipment ownership.
- `arch_verify_template`: matching template under `slashCommands/templates/README_ArchVerifyDesignTemplate.md`.
- `detail_verify_design`: optional project-root `README_DetailVerifyDesign.md` that supplies promoted `SysTesting`/`UserTesting` TP IDs.

## Method References

- [Px-SpecFlow flow](../../flows/Px-SpecFlow.md)
- [methodPrompts README](../../../methodPrompts/README.md)

## Skill Integration Policy

- Skill-first rule: if relevant architecture skills exist in the workspace, use them for this command execution.
- Preferred skills and usage:
	- `define-bounded-contexts` and `define-ubiquitous-language` to partition problem subdomains into Bounded Contexts, identify the system's Core Concepts (Entities, Values, Invariants, Events, Boundaries), and codify canonical terms and rejected synonyms in `README_UbiLang.md` before component/API design begins.
	- `design-architecture-viewpoints` for stakeholder-to-viewpoint mapping, view coverage depth, inter-view consistency checks, and the Security Perspective (trust boundaries, STRIDE threat models, principals vs. assets).
	- `apply-architectural-tactics` for ASR extraction, measurable quality-attribute scenarios, tactic selection (including security tactics: detect, resist, react, recover), and tradeoff clarity.
	- `document-architectural-decisions` for ADR-quality alternatives/argument/implication structure when architecture-significant choices are made.
	- `design-tool-use-sandboxing` when the architecture involves CodeAgents, LLM tool execution, or runtime sandboxes (partitioning safe read-only tools vs. dangerous mutative actions with human approval gates).
	- `analyze-with-tactics-questionnaires` for evaluating security, availability, and modifiability tactics against architectural questionnaires.
- Builtin fallback rule: if one or more relevant skills are unavailable, apply the learned builtin-skill checklist in this command covering: core system concepts and bounded-context ubiquitous language (`README_UbiLang.md`), stakeholders and concerns, view-set selection (`Candidate View-Set Comparison` with C4 as `Recommended starter` and justified non-C4 options), 8-element View Packets (`inline` default or `linked-file` master-index split), placeholder discipline (`N/A because ...` / `TBD by <owner/date or milestone>`), authoritative `README_DetailDesign.md` linking, `Cross-View Element Correspondence`, `Architecture Documentation Roadmap`, at least three measurable quality scenarios, explicit tradeoffs/risks, security/sandbox boundaries, and decision traceability.
- Completion rule: command completion must not depend on skill availability. Skills are preferred when present; builtin-skill behavior is mandatory fallback.

### Builtin Skill Checklist (when skills are unavailable)

- Concept & ubiquitous-language builtin: identify the system's key domain concepts and Bounded Context boundaries in `README_ArchDesign.md`, and synchronize their canonical names, exact definitions, and forbidden synonyms in `README_UbiLang.md`.
- Viewpoint & view-selection builtin: identify at least three stakeholder groups, map each to concerns in `### Stakeholder-Concern-View Candidate Matrix` with depth (`none / overview / moderate / detailed`), packaging (`inline / linked-file`), and `N/A because <reason>` for excluded views; select `C4` (`Recommended starter` for ordinary software-centric systems) or a justified non-C4 view set (`Views & Beyond`, `Rozanski & Woods`, `Kruchten 4+1`, `Embedded / Digital-Media Pipeline-Hardware-RTOS`) from `### Candidate View-Set Comparison`.
- View-packet & placeholder builtin: author every selected view as an 8-element View Packet (`Purpose & Intended Readers`, `Primary Presentation`, `Notation Key`, `Element and Relationship Catalog`, `Context`, `Interface and Behavior Links`, `Variability Guide`, `Rationale`); default to `inline` packaging (or `linked-file` when advisory complexity heuristics trigger while keeping `README_ArchDesign.md` as master index); mark omissions `N/A because <reason>` and unknowns `TBD by <owner/date or milestone>`, and link interface/behavior detail to authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_ErrorDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` docs instead of duplicating them.
- Consistency & correspondence builtin: populate `## Cross-View Element Correspondence` (`Unified Cross-View Correspondence Table` + optional supplementary pairwise tables for complex many-to-many relations) and explicitly check Context vs Functional boundaries, Functional vs Development ownership, and Concurrency vs Deployment placement.
- Roadmap builtin: populate `## Architecture Documentation Roadmap` mapping reader roles and questions to View Packets and related SPEC docs, aligned with `README.md` `## SPEC Docs`.
- Tactics builtin: define at least three measurable quality scenarios using `Source, Stimulus, Environment, Response, Response Measure`.
- Security & trust boundary builtin: when security design is in scope, identify protected assets, trust boundaries, STRIDE threats, constitutional invariants ($K$), and least-privilege tool sandboxing.
- Tradeoff builtin: record at least two sensitivity points and two tradeoff points for major design decisions.
- Decision builtin: when architecture-significant choices exist, include alternatives, selected option, argument, implications, and trace links.

## Output Contract

- Project-root `README_ArchDesign.md` (plus any linked external view-packet files when `Packaging = linked-file`) containing `## When, Where, and Why`, `## Architecture Documentation Roadmap`, high-level architecture goals, module boundaries, dependencies, data flow, key decisions, and risks.
- Explicit module-context section: module responsibility, owned boundaries, public surface, and interaction contracts with systems that use this module.
- Explicit consuming-system context section: upstream/downstream systems, integration responsibilities, and trust/failure boundaries.
- Explicit `## View-Set Selection and Packaging` (`### Candidate View-Set Comparison` + `### Stakeholder-Concern-View Candidate Matrix` with depth `none / overview / moderate / detailed`, packaging `inline / linked-file`, and `N/A because <reason>` exclusions) and view-set-neutral 8-element View Packets (inline default, or `linked-file` indexed from `README_ArchDesign.md` as authoritative master index) enforcing `N/A because <reason>` / `TBD by <owner/date or milestone>` placeholders and linking authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_ErrorDesign.md` / `README_DetailVerifyDesign.md` / `README_ArchVerifyDesign.md` surfaces without duplication.
- Explicit `## Cross-View Element Correspondence` (`Unified Cross-View Correspondence Table`, plus optional pairwise tables for complex many-to-many mappings) and `## Inter-View Consistency Checks`.
- Architecture-oriented SPEC surface coverage, declaring whether usage, error, resource, performance, compatibility, diagnosis, verification, and state concerns are covered here, delegated, deferred, or marked `N/A because ...`.
- `README_ArchVerifyDesign.md` when verification topology changes, carrying the level-and-boundary map, target runtime environment matrix, peer/dependency double credibility, promoted TP IDs, and evidence/equipment ownership.
- Created `README_ArchDesign.md` must be based on the `slashCommands/templates/README_ArchDesignTemplate.md` template.
- Integration alignment between components and interfaces, establishing adapter boundaries for IDEs/agents.
- Explicit technical trade-offs and rationale recorded under Key Decisions.

## Conflict Guard

For `architecture_scope: verification_only`, update only
`README_ArchVerifyDesign.md` with the SUT boundary, TestLevel/runtime matrix,
peer credibility, quality scenarios, and evidence ownership. This scope MUST NOT
require product C4 views, product view packets, or creating/updating
`README_ArchDesign.md`. The default `product` scope retains the complete product
architecture contract.

Preserve the registered StoryIdAlias when referencing requirements. Architecture verification defines strategy and may reference promoted TP IDs from detailed verification design; it does not allocate duplicate TP definitions. Initial strategy may record future TP-design work without fabricating IDs or completed coverage.

Do not start low-level detailed design, test writing, or coding from this command. Route to `SPEC_reviewArchDesign` next.

ONE-MORE-THING: ask developer if something not sure

# SPEC_reviewArchDesign

## Metaspec Workspace

Before reading or writing any SpecCoding artifact, follow [Metaspec Workspace Resolution](../../MetaspecWorkspaceResolution.md). Use `projectContext.md` to declare or retrieve `metaspec_root`; supported roots are `.catdd/metaspec`, `.agents/metaspec`, and legacy `.catdd/spec`.

## Purpose

Review high-level architecture design immediately after `SPEC_takeArchDesign` and before `SPEC_takeDetailDesign`, so architecture boundary mistakes are found before detailed class, API, or test design begins.

Model guidance: use a SOTA reasoning-capable LLM for this command (for example, GPT-5.5-xHigh) because approving or rejecting architecture requires deep thinking about system boundaries, competing constraints, and complex trade-offs.

## CoT Pattern

**ReACT** — Reasoning + Acting. This command must inspect the architecture-changing active user story, `projectContext.md`, `README_ArchDesign.md`, and the matching ZH mirror when present; reason about architecture completeness, traceability, module boundaries, runtime adapters, and design risks; then produce a PASS, REVISE, or ASK finding with actionable evidence. When the architecture document already reflects earlier architecture work, review whether the current story is correctly represented as an architecture-changing update instead of requiring every opened story to appear as an architecture trace owner.

### ReACT Execution

Repeat until the finding is stable and every finding is actionable.

1. **Thought** — Read the story, project context, `README_ArchDesign.md`, and the ZH mirror when present. Walk the Review Checklist and name the items that fail.
2. **Action** — Run the Builtin Skill Gates (or the preferred skills when available) and write one verdict — `PASS`, `REVISE`, or `ASK` — with one evidence line per failed item.
3. **Observation** — Check every finding cites a document section and states what would make it pass. A finding that only says "unclear" returns to **Thought**. A finding demanding that an unrelated consuming story appear as an architecture trace owner is invalid and must be dropped.
4. **Stop** — Exit on a stable verdict. `PASS` → `SPEC_takeDetailDesign`; `REVISE` → `SPEC_updateArchDesign`; `ASK` → stop and ask the developer.

### Worked Example

Gating the architecture for the multi-gateway story:

```text
/SPEC_reviewArchDesign
doing_user_story: <metaspec_root>/doingUS/20260904-multi-gateway-UserStory.md
readme_arch_design: README_ArchDesign.md
readme_arch_design_zh: README_ArchDesign_ZH.md
```

Expected result — two passes:

- **Thought**: checklist walk finds only two measurable quality scenarios, and the EN/ZH mirrors differ by one heading.
- **Action**: Quality gate → REVISE (fewer than three scenarios). Mirror check → REVISE. Verdict `REVISE` with two evidence lines.
- **Observation**: a third draft finding said "the component view feels overloaded" — no section cited, no pass condition → not actionable → back to **Thought** → restated as "Component view: `GatewayRouter` owns both routing and retry; split or document why one component owns both".
- **Observation (pass 2)**: all three findings cite a section and a pass condition → verdict stable.
- Reported: `REVISE` → `next_command = SPEC_updateArchDesign`. Detail design is blocked until this passes.

## Inputs

- `doing_user_story`: active story under `<metaspec_root>/doingUS/` that creates or changes architecture decisions, architecture boundaries, deployment/runtime strategy, or architecture-oriented SPEC surfaces.
- `projectContext_file`: current project context.
- `architecture_scope`: optional `product | verification_only`, default
  `product`.
- `readme_arch_design`: project-root or module-scoped `README_ArchDesign.md`.
- `readme_arch_design_zh`: optional matching `README_ArchDesign_ZH.md` mirror.
- `readme_ubilang`: optional project-root `README_UbiLang.md` (architecture-owned ubiquitous language and normative vocabulary surface) to check against architecture boundaries and views.
- `arch_verify_design`: optional project-root or module-scoped `README_ArchVerifyDesign.md` carrying the `SysTesting`/`UserTesting` strategy.
- `reference_docs`: optional user stories, usage design, user guide, external architecture references, or framework notes relevant to the story.

## Method References

- [Px-SpecFlow flow](../../flows/Px-SpecFlow.md)
- [methodPrompts README](../../../methodPrompts/README.md)

## Skill Integration Policy

- Skill-first rule: if relevant architecture skills exist in the workspace, use them for this review.
- Preferred skills and usage:
	- `define-bounded-contexts` and `define-ubiquitous-language` to audit that every Bounded Context has a coherent Core System Concept Model and that `README_ArchDesign.md` and `README_UbiLang.md` agree on canonical concept names with zero synonym drift (`EPIC I2.1`).
	- `design-architecture-viewpoints` to strengthen viewpoint completeness, inter-view consistency findings, and Security Perspective coverage (trust boundaries, STRIDE).
	- `apply-architectural-tactics` to evaluate measurable quality scenarios, tactic adequacy (including security tactics: detect, resist, react, recover), and architecture tradeoff points.
	- `document-architectural-decisions` to validate ADR completeness (alternatives, argument, implications, decision state, trace links).
	- `design-tool-use-sandboxing` to evaluate agentic tool-use safety, execution sandboxes, and human-in-the-loop approval gates.
	- `analyze-with-tactics-questionnaires` to systematically audit security, availability, and performance questionnaires against architectural evidence.
- Builtin fallback rule: if one or more relevant skills are unavailable, review with the learned builtin-skill gate set covering: view-set selection & neutrality, 8-element view packets & master-index packaging, non-duplication of authoritative DetailDesign/VerifyDesign specs, placeholder discipline, cross-view element correspondence & documentation roadmap, boundary clarity, dependency direction, runtime/deployment clarity, measurable quality scenario coverage, security/trust-boundary completeness, and ADR traceability for architecture-changing decisions.
- Completion rule: the review must remain executable and decisive without skill loading. Skills are preferred when present; builtin-skill behavior is mandatory fallback.

### Builtin Skill Gates (when skills are unavailable)

- View-Set Selection & Neutrality Gate: accept justified non-C4 view sets (Views & Beyond, Rozanski & Woods, Kruchten 4+1, Embedded / Digital-Media Pipeline-Hardware-RTOS) when stakeholder/concern mapping, depth (`none / overview / moderate / detailed`), and excluded-view rationale (`N/A because <reason>`) hold; return `REVISE` (`rework_route = SPEC_updateArchDesign`) if C4 is mandated without stakeholder/concern selection or if depth or excluded-view rationale (`N/A because ...`) is omitted.
- View-Packet & Packaging Gate: verify every selected view uses an 8-element View Packet (`inline` by default, or `linked-file` packets indexed from `README_ArchDesign.md` as authoritative master index with every linked file conforming to the 8-element schema); return `REVISE` (`rework_route = SPEC_updateArchDesign`) when any selected View Packet omits its `Notation Key`, `Element and Relationship Catalog`, or other required packet elements, or when `linked-file` packets break `README_ArchDesign.md` master-index links.
- Non-Duplication Gate: verify View Packets link interface and behavior detail to authoritative docs rather than copying them; return `REVISE` (`rework_route = SPEC_updateArchDesign`) when View Packets duplicate authoritative `README_DetailDesign.md`, `README_StateDesign.md`, `README_ErrorDesign.md`, `README_DetailVerifyDesign.md`, or `README_ArchVerifyDesign.md` interface or behavior specifications instead of linking.
- Placeholder Discipline Gate: return `REVISE` (`rework_route = SPEC_updateArchDesign`) when omitted sections are left blank instead of `N/A because <reason>` or when unknown architecture facts use blank cells or bare `TBD` lacking `TBD by <owner/date or milestone>`.
- Cross-View Correspondence & Roadmap Gate: require `## Cross-View Element Correspondence` (`Unified Cross-View Correspondence Table`, explicitly permitting optional supplementary pairwise correspondence tables beneath it for complex many-to-many mappings) for multi-view architectures and `## Architecture Documentation Roadmap` aligned with `README.md` `## SPEC Docs`; return `REVISE` (`rework_route = SPEC_updateArchDesign`) if cross-view mappings or reader roadmaps are missing or contradictory.
- Viewpoint gate: FAIL if stakeholder concerns are not represented in architecture views.
- Consistency gate: FAIL if major cross-view contradictions are found (module ownership, runtime placement, boundary direction).
- Quality gate: REVISE if fewer than three measurable quality scenarios are documented.
- Security & constitutional gate: REVISE if protected assets, trust boundaries, or constitutional invariants ($K$) are omitted when security design is in scope.
- Tradeoff gate: REVISE if decisions lack explicit sensitivity/tradeoff analysis.
- Decision gate: REVISE if architecture-significant decisions lack alternatives, rationale, implications, or trace links.
- Normative & ubiquitous-language gate (`EPIC E1.4 & I2.1`): REVISE if architectural invariants ($K$) or boundary obligations omit controlled modal vocabulary (`MUST` / `MUST NOT` / conditional `SHOULD` / `MAY`) or introduce synonym drift against `README_UbiLang.md`.
- Cross-artifact semantic-delta gate (`EPIC I2.3 / Transformation Preservation`): build a **Cross-Artifact Semantic-Delta Matrix** (`Source Obligation (US/AC/ASR) -> Story / Guide -> ArchDesign / UbiLang / ArchVerifyDesign`) classifying each obligation transformation as `KEPT`, `DETAILED` (with rationale), `REASSIGNED` (with owner), `EXCLUDED` (with approval), `VIOLATED`, or `UNKNOWN`. Any `VIOLATED` transformation triggers `REVISE` (`rework_route = SPEC_updateArchDesign`); any `UNKNOWN` transformation triggers `ASK` or `BLOCKED`.

## Output Contract

- `review_verdict`: one of `PASS`, `REVISE`, `BLOCKED`, or `ASK`, with optional `severity: blocking | advisory` and a required `rework_route` whenever the verdict is not `PASS`.
- Evidence for each finding, grounded in the architecture-changing story, project context, architecture document, any `linked-file` view-packet files, and mirror document when present.
- Cross-Artifact Semantic-Delta Matrix (`Story / Guide -> ArchDesign / UbiLang / ArchVerifyDesign`) classifying every in-scope obligation transformation as `KEPT`, `DETAILED`, `REASSIGNED`, `EXCLUDED`, `VIOLATED`, or `UNKNOWN`.
- Checks for view-set selection & neutrality (C4 starter or justified non-C4), 8-element View Packets & `inline`/`linked-file` master-index packaging, placeholder discipline (`N/A because ...` / `TBD by ...`), non-duplication of authoritative `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` specs, `## Cross-View Element Correspondence` (+ optional pairwise tables), `## Architecture Documentation Roadmap` (aligned with `README.md` `## SPEC Docs`), module boundaries, dependency direction, AgentSDK/CaTDD separation, runtime adaptation strategy, trace/audit/control coverage, Mermaid-renderable architecture views, and Px-SpecFlow architecture-oriented surface coverage.
- Checks that architecture remains module-context centered and explicitly documents systems consuming the module and their integration boundaries.
- EPIC sufficiency dispositions for the architecture scope (`E2 Singular` architecture facts, `P1 Dependency Control`, `P2 Complete` quality/security constraints, `I2 Consistent` cross-view alignment, `C1 Scope Discipline`) to feed `## EPIC Specification Sufficiency` in `*-UserStory-Tasks.md`.
- Plan & `## Trajectory` handoff: when the story has a paired `*-UserStory-Tasks.md` artifact, route through `SPEC_updateMadePlan` after this review (`PASS` or `REVISE`) to update `## EPIC Specification Sufficiency`, append the architecture review verdict to `## Trajectory`, mark architecture tasks `[x]` (or record `ARCH-REV-*` rework attempt $k/3$), and refine detail-design tasks.
- If `PASS`: next recommended command is `SPEC_takeDetailDesign` (via `SPEC_updateMadePlan` when `*-UserStory-Tasks.md` is active).
- If `REVISE`: next recommended command is `SPEC_updateArchDesign` to revise the architecture design before detailed design begins (recording the rework attempt via `SPEC_updateMadePlan`).
- If `ASK`: stop and ask the developer for the missing product, architecture, or review decision.
- If `BLOCKED`: the architecture source or the story needed for the review is unavailable; report the missing artifact and `rework_route`.

## Review Gate Contract

- Reviews: the architecture design documents against the architecture-changing story, `projectContext.md`, and the consuming-system context.
- Does not: author or revise architecture (`SPEC_updateArchDesign`), review detail design, tests, or product code, or approve a boundary it cannot explain.
- `review_verdict`: exactly one of `PASS`, `REVISE`, `BLOCKED`, or `ASK` per pass. `ASK` brings the human developer into the loop and is the same outcome `ONE-MORE-THING` produces.
- `severity`: optional `blocking | advisory` (default `blocking`); `advisory` marks findings that do not stop the gate.
- `rework_route`: required whenever the verdict is not `PASS`; it names the owning command for each finding.
- Read-only by default: report and route. Do not repair the reviewed artifact unless the developer explicitly approves a repair.
- Source-first: read the upstream source artifact before judging the artifact under review.
- Every finding cites a file, an ID, or a verification signal; an uncitable finding is dropped or chased with one more read.
- One verdict per pass, stable across passes; a repeat pass with identical findings and no changed evidence is the last pass.
- Rework is bounded by `max_rework_attempts` (default `3`) and the `Px-SpecFlow` Loop Guard stop conditions.
- Report `next_command = <COMMAND>` whenever the verdict is not `PASS`. The mapping from older verdict wording lives in the flow's Review Gate Contract table.

## Review Checklist

- Architecture decisions trace to the architecture-changing story or explicitly listed architecture-changing baseline/update stories, and to `projectContext.md`.
- View selection precedes diagramming (`### Candidate View-Set Comparison` + `### Stakeholder-Concern-View Candidate Matrix` with depth `none / overview / moderate / detailed` and `N/A because <reason>` for excluded views); justified non-C4 view sets are accepted and unjustified C4 hardcoding is rejected.
- Every selected view is a Mermaid-renderable 8-element View Packet (including `Notation Key`, `Element and Relationship Catalog`, and authoritative links to `README_DetailDesign.md` / `README_StateDesign.md` / `README_DetailVerifyDesign.md` with zero duplication); `linked-file` split packets maintain `README_ArchDesign.md` as authoritative master index.
- Placeholder discipline holds throughout (`N/A because <reason>` for omissions; `TBD by <owner/date or milestone>` for unknowns; zero blank cells or bare `TBD`).
- `## Cross-View Element Correspondence` maintains the `Unified Cross-View Correspondence Table` (plus optional supplementary pairwise tables for complex many-to-many mappings) and `## Architecture Documentation Roadmap` routes readers consistently with `README.md` `## SPEC Docs`.
- Module boundaries are clear enough to drive detail design.
- Module context and consuming-system context are explicit enough to drive integration-safe detail design.
- CaTDD method semantics remain delegated to `methodPrompts/` and `slashCommands/`.
- Generic AgentSDK concerns remain independent of CaTDD category/status meaning.
- Runtime targets, adapters, deployment boundaries, and command execution boundaries are explicit.
- Verification topology holds when an architecture verify design exists: every `SysTesting`/`UserTesting` obligation traces to a promoted TP ID, target environments and doubles carry credibility arguments, and evidence/equipment ownership is explicit.
- Auth, audit, auto, hooks, control, diagnostics, trace, and failure paths are covered or intentionally deferred.
- EN/ZH architecture mirrors have matching heading structure when both are present.

## Loop Guard

On `REVISE`, route to `SPEC_updateArchDesign` and record structured findings. The `SPEC_updateArchDesign -> SPEC_reviewArchDesign` rework cycle is bounded by `max_rework_attempts` (default `3`) and the `Px-SpecFlow` Loop Guard stop conditions: after repeated no-progress or exhausted attempts, route to `SPEC_abortUserStory` or `ASK`, never a third silent retry. Do not claim architecture review progress without changed evidence between passes.

## Conflict Guard

For `architecture_scope: verification_only`, review
`README_ArchVerifyDesign.md` without requiring product C4 views, product view
packets, or a product architecture document. The default `product` scope
requires the full product architecture review.

Resolve StoryIdAlias and promoted TP references through the registry and detailed verification-design ledger. Architecture strategy must preserve those identities and must not redefine TP obligations or AC ownership in a second ledger.

Do not approve an architecture that cannot explain its system boundary, module ownership, dependency direction, runtime/deployment boundaries, and traceability back to requirements.
Do not approve an architecture that omits consuming-system context for the designed module.

ONE-MORE-THING: ask developer if something not sure

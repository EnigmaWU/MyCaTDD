# SPEC_slashCommandTemplate

Use this template before creating any concrete `SPEC_*` slash command.

The template is intentionally plain Markdown so it can be used by Copilot, Cline, Continue, `utCodeAgentCLI`, or any assistant that can consume prompt text. It **MUST NOT** depend on one editor, one model provider, one programming language, or one tool runtime.

A `SPEC_*` command drives one SpecCoding lifecycle step. It uses CaTDD methods defined in `methodPrompts` and lifecycle rules defined in `flows/Px-SpecFlow.md`; it **MUST NOT** redefine CaTDD category semantics or SpecFlow lifecycle rules.

Compared with `methodPrompts`, a `SPEC_*` command should be more flow-first and automation-friendly: it tells a CodeAgent what lifecycle step to run now, what to read, what artifact to produce, what gate to apply, and what command should come next.

A `SPEC_*` command operates on lifecycle artifacts — project context, pending news, user stories, design docs, tests, product code, and commit/CI state — not on test categories or category skeletons directly.

## Normative Language Rule (`EPIC E1.4 & I2.1`)

All `SPEC_*` commands and the artifacts they produce **MUST** use controlled normative keywords and project ubiquitous language (`README_UbiLang.md`):

- **`MUST`** (`SHALL`): hard mandatory obligation that blocks the gate (`REVISE` / `BLOCKED`) if unsatisfied.
- **`MUST NOT`** (`SHALL NOT`): hard prohibition or safety/security boundary.
- **`SHOULD` / `SHOULD NOT`**: conditional preference that may be bypassed only with a recorded tradeoff, ADR, or explicit exception condition.
- **`MAY`**: explicitly optional behavior.
- **No Synonym Drift (`I2.1`)**: domain terms **MUST** match `README_UbiLang.md` (referenced from `.catdd/metaspec/projectContext.md`); unapproved aliases or weak modals (`"should"` / `"might"` in an AC) are flagged as `SMELL-MODAL`.

## Metaspec Workspace Resolution

Every command **MUST** follow [Metaspec Workspace Resolution](MetaspecWorkspaceResolution.md) before reading or writing lifecycle artifacts. The resolved root is declared as `metaspec_root` in `projectContext.md` and can be `.catdd/metaspec`, `.agents/metaspec`, or legacy `.catdd/spec`. New examples and installations use `.catdd/metaspec`.

## Command Header

- `Command`: `SPEC_<verb><Object>`
- `Flow`: `Px SpecFlow`
- `CaTDD Method Source`: `methodPrompts/README.md` and method-specific prompts as needed
- `SpecCoding Lifecycle Source`: `flows/Px-SpecFlow.md`
- `Adapter target`: Copilot prompt, Cline command/rule, Continue command, `utCodeAgentCLI` command, or another existing CodeAgent surface

## CoT Pattern

State which Chain-of-Thought reasoning pattern this command uses and why.

Choose one based on the command's decision complexity:

- **ReACT** — Reasoning + Acting (capitalization follows the original research convention emphasizing *Re*asoning + *Act*ing): Use when the command must inspect current lifecycle state, decide what to do, act, and observe the result iteratively. Suitable for analysis, design, and review commands that may encounter incomplete or ambiguous inputs.
- **ToT** — Tree of Thoughts: Use when the command must generate multiple candidate artifacts or approaches, evaluate each against quality criteria, and select the best. Suitable for commands that compare design alternatives, story quality options, or competing next-step paths.
- **Linear** — Direct execution: Use when the command's action is deterministic given complete and valid inputs and no branching is expected. Suitable for simple artifact movement, context initialization, or atomic commit and CI steps.

State the chosen pattern here and explain why it fits this command's decision structure, then write the matching `### <Pattern> Execution` subsection below. A pattern **MUST NOT** be declared without its executable loop.

### ReACT Execution (when CoT Pattern = ReACT)

Repeat until the output artifact is complete and the output contract is satisfied:

1. **Thought**: Inspect the listed input artifacts and method references. Identify current lifecycle state, gaps, conflicts, or missing information.
2. **Action**: Perform the specific operation this command owns — create, update, review, or move the named artifact.
3. **Observation**: Verify the output artifact meets the output contract. Name the condition that sends execution back to **Thought** or **Action**.
4. **Stop**: Exit on a stable result. If the observation reveals a quality issue or missing information, surface it as a question or assumption and stop instead of inventing requirements.
5. Report the artifact produced, assumptions made, conflicts found, and the next recommended command.

### ToT Execution (when CoT Pattern = ToT)

1. **Generate**: Produce two or more candidate approaches, artifact outlines, or next-step options from the input artifacts.
2. **Evaluate**: Assess each candidate against the quality criteria in the output contract and the lifecycle rules in `Px-SpecFlow`. Reject candidates whose prerequisite evidence does not exist today.
3. **Select**: Choose the best candidate. If no candidate is clearly best, present the top options and ask the developer to choose.
4. **Execute**: Apply the selected candidate to produce the output artifact.
5. **Verify**: Confirm the output artifact meets the output contract. Name the condition that sends execution back to **Select**. Report the decision rationale, assumptions, and next recommended command.

### Linear Execution (when CoT Pattern = Linear)

Run these steps once, in order. State explicitly that there is no retry loop.

1. Read the listed inputs and method references.
2. Preserve existing lifecycle artifact traceability, status markers, and naming conventions.
3. Perform only this command's requested step.
4. Report the artifact produced, assumptions made, and next recommended command.
5. Avoid product-specific, editor-specific, model-specific, or language-specific behavior unless explicitly supplied as input.

### Worked Example

Walk the loop above through one concrete, realistic invocation. Required in every command.

1. Show the invocation as a `text` block: the command name and its actual input values.
2. Walk each named step of the chosen pattern, showing what that step concludes on this input.
3. Show at least one step failing its own check where the pattern allows it, so the loop condition is visible rather than decorative.
4. End with the next recommended command.

## WHO

State who invokes this command and who should act on it.

- Primary user: Developer
- Assistant consumer: Copilot, Cline, Continue, `utCodeAgentCLI`, or compatible CodeAgent
- Ownership rule: the developer owns product intent and story acceptance criteria; `methodPrompts` owns CaTDD method semantics; `Px-SpecFlow` owns lifecycle rules; the assistant owns faithful execution of the command contract

## WHAT

State exactly what this command does.

- Name the single lifecycle step this command performs.
- Name the expected artifact it creates, updates, reviews, or moves.
- Keep the command small enough to be invoked independently.

## WHEN

State when to use this command.

- Describe valid starting conditions and required preconditions.
- Describe when not to use it.
- Name the previous and next commands in the SpecCoding lifecycle.

## WHERE

State where the command reads and writes.

- Input artifacts: lifecycle files under the resolved `metaspec_root`, project-root `README*` SPEC docs, test files, product code files
- Output artifacts: same category as inputs, updated by this command
- Related `methodPrompts` references
- Related flow document: `flows/Px-SpecFlow.md`
- Previous and next commands in the lifecycle

For registered-story work, preserve the Story ID/StoryIdAlias/CreatedAt mapping and resolve aliases through the registry. Only explicit story creation allocates a new pair under the canonical identity contract. US/CaTDD-AC definitions stay in the declared requirements source, TP definitions in verification design, and TC definitions in test files. Every CaTDD-AC uses `From / Given / When / Then / Counter`; unresolved `From` evidence triggers `AskWhy`. New child references use alias-qualified IDs and explicit ownership/coverage links.

## WHY

State why this command exists.

- Explain the developer value.
- Explain the SpecCoding lifecycle reason.
- Explain how it reduces ambiguity or repeated manual effort.

## HOW

The execution procedure lives in the `### <Pattern> Execution` subsection under `## CoT Pattern`, so the declared pattern and its loop cannot drift apart. Do not restate that procedure here or in a separate prompt-template section.

Px-SpecFlow commands should declare how they behave in `manualMode` versus `autonomousMode`:
- `manualMode` is the default for all commands. The assistant pauses after each step, asks focused questions when intent, criteria, or safety is unclear, and waits for developer confirmation before proceeding.
- `autonomousMode` is opt-in, triggered at entry commands (e.g. `SPEC_importIssue`, `SPEC_openUserStory`) via `execution_mode: autonomousMode`.
- **Orientation Boundary**: ONLY `implementation-oriented` stories support `autonomousMode`. If triggered on `intent-clearing`, `requirement-oriented`, or `design-oriented` work, commands must halt, force `manualMode`, and require developer interactive confirmation.
- **Analysis Mode**: Within analysis commands (`SPEC_analyzeIssue`, `SPEC_analyzeFeature`) running under `manualMode`, local `analysis_mode` (`BRAINSTORM | AUTONOMOUS`) selects between interactive step-by-step discussion and one-shot pipeline execution, while the story lifecycle remains in `manualMode`.
- **The ONE-MORE-THING Universal Stop Rule**: Whenever an agent encounters an uncertain, missing, conflicting, or unconfirmed condition, it **MUST STOP** and ask the developer for an answer, whether in `manualMode` or `autonomousMode`. Autonomy is never a license to guess or invent requirements. In `autonomousMode`, hitting a ONE-MORE-THING condition immediately halts progression and outputs `status: manual_required: ONE-MORE-THING: <question>`.

## Subagent Recommendation

Include this section when the command is suitable for background delegation during an active conversation.

State whether this command should be delegated to a subagent and explain when delegation is preferable:

- **When to delegate**: describe the mid-conversation trigger (for example, a new issue or idea surfaces while other work is in progress).
- **What to capture**: list the context the caller should pass as subagent inputs (for example, source text or URL and relevant project context).
- **What to expect back**: describe what the subagent reports on completion (for example, the output file name).
- **Caller behavior**: state that the main conversation may continue without waiting for the subagent to finish.

Omit this section for commands that must run synchronously or whose output is immediately needed by the next step in the flow.

## Input Contract

Product Requirements commands define their PRD source/root and
`prd_operation` inputs explicitly, then reference the method-owned Product
Requirements semantics in `methodPrompts/` instead of restating them here.

List command parameters using portable placeholders:

- `{{doing_user_story}}`: active user story file under `<metaspec_root>/doingUS/`
- `{{todo_user_story}}`: selected user story under `<metaspec_root>/todoUS/`
- `{{pending_file}}`: pending issue, feature, or imported user-story input under `<metaspec_root>/pendingNews/`
- `{{analyzed_file}}`: archived raw issue, feature, or imported user-story input under `<metaspec_root>/analyzedNews/`
- `{{projectContext_file}}`: `<metaspec_root>/projectContext.md`, including its `metaspec_root` declaration
- `{{readme_spec_files}}`: one or more project-root `README*.md` SPEC docs
- `{{related_docs}}`: optional architecture, design, test, or reproduction notes
- `{{developer_goal}}`: optional developer intent or context that is not captured in artifacts
- `{{execution_mode}}`: optional `manualMode | autonomousMode` (default: `manualMode`; `autonomousMode` is strictly supported only for implementation-oriented stories)

## Output Contract

Define the expected response shape:

- Artifact created, updated, reviewed, or moved
- Lifecycle state change applied
- Execution mode applied, why it was selected, and orientation guard status
- Assumptions made and questions surfaced
- Conflicts or quality failures found and reported
- Next recommended command

## CodeAgent Compatibility

- Use plain Markdown and explicit artifact paths.
- Do not rely on a specific slash-command engine.
- Do not assume a specific tool name, editor API, model vendor, or programming language.
- Keep command intent parseable by humans and CodeAgents.
- Treat native Copilot, Cline, Continue, and `utCodeAgentCLI` forms as adapters over this command intent.
- When command behavior conflicts with `methodPrompts` or `Px-SpecFlow`, treat those as source of truth.

ONE-MORE-THING: ask developer if something not sure (Universal Stop Rule: MUST halt and ask developer in both manualMode and autonomousMode)

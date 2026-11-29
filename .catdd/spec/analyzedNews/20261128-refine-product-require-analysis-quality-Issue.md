# Refine `SPEC_analyzeProductRequire` with the Selected Top-Three PRD Quality Lessons

status: analyzed
analyzed_by: SPEC_analyzeIssue
analyzed_on: 2026-11-28
analysis_mode: BRAINSTORM
analysis_depth: detailed
generated_todo_story:
  - `.catdd/spec/todoUS/20261128-refine-product-require-analysis-quality-UserStory.md`
project_story_ledger: `README_UserStories.md`
related_closed_story: `.catdd/spec/doneUS/20261118-prd-specflow-support-UserStory.md`

> **Classification:** issue
> **Status:** analyzed
> **Imported On:** 2026-11-28
> **Import Mode:** inline
> **Source:** Developer request in the MyCaTDD project conversation
> **Next Command:** `SPEC_openUserStory`

Imported via `SPEC_importIssue` on 2026-11-28. Analyzed via `SPEC_analyzeIssue` on 2026-11-28.

## Source Request

```text
refine selected top3 into SPEC_analyzeProductRequire
```

The selected top three are the three refinement areas identified in the prior
reference-document review.

## Observed Behavior

`SPEC_analyzeProductRequire` already captures a living PRD model with PAM goals,
Business Event / BUC / PUC boundaries, Brown Cow solution quarantine, clause
conservation, waves, hidden NFRs, open issues, and selected-feature handoff.

The command does not yet make these selected research mechanisms fully explicit
or executable:

1. The Volere-derived requirements quality and completeness mechanisms are
   summarized but not implemented as a complete PRD quality gate.
2. The Interactive Oversight / HiddenLens five-module elicitation tree and
   hidden-assumption sweep are named but not fully specified as mandatory
   analysis steps.
3. The SeGa / Spec-Driven PBT Functionality and Invariant Index and the
   PRDBench / Zero2Repo separation between product obligations, interface
   obligations, tail rules, and verification surfaces are not yet explicit.

## Expected Behavior

Refine only `SPEC_analyzeProductRequire`, its directly referenced Product
Requirements method/template surfaces, and associated contract verification so
the command produces a higher-quality living PRD.

### Selected Refinement 1: Volere Quality and Completeness Gate

Use the Volere study to add:

- explicit PAM goals;
- stakeholder map including negative stakeholders and adjacent systems;
- Business Event -> BUC -> Brown Cow essence -> PUC derivation;
- Non-Event, Event-CRUD, custodial-process, migration, and new-problem probes;
- the 10-test requirements Quality Gateway:
  within scope, relevant, complete, meaningful, testable fit criterion,
  consistent terminology, viable, requirement-versus-solution, no gold plating,
  and no unapproved creep;
- `Originator`, `Sat/Dissat`, and explicit `Conflicts`;
- Rabbit / Horse / Elephant formality profiles and breakout conditions.

### Selected Refinement 2: Five-Module Elicitation and Hidden Assumptions

Use the Interactive Oversight and HiddenLens study to require:

- five named elicitation modules:
  Objectives and Actors; Capabilities and Boundaries; Rules and Data;
  six-axis Hidden NFRs; and Slicing and MVP Scope;
- three-to-five ranked closed-form options per unresolved node;
- `DontCare` delegating to `projectContext.md` defaults;
- `DontKnow` producing a blocking Pink Question;
- persisted preference propagation and frozen review checkpoints;
- a mandatory six-axis Hidden Assumption Sweep across Performance, Security,
  Scalability, Usability, Reliability, and Domain concerns;
- routing of each hidden assumption or Pink Question to the owning design or
  project-context surface.

### Selected Refinement 3: Functionality, Invariant, Tail-Rule, and Interface Separation

Use SeGa, Spec-Driven PBT, PRDBench, and Zero2Repo to require:

- a compact Functionality and Invariant Index containing functionality ID and
  intent, PRD evidence span, domain terms, and cross-story workflow/state
  invariants;
- atomic tail-rule extraction with 100% disposition conservation;
- separation of product `youWantR` obligations from candidate interface-contract
  obligations owned by architecture/detail design;
- preservation of data requirements without prematurely embedding exact API,
  CLI, signature, or exception contracts in the PRD;
- relevance-scoped downstream story extraction using only the selected
  functionality, relevant clauses/invariants, and their evidence spans;
- explicit UnitTesting, CLI/API SysTesting, and artifact/workflow UserTesting
  obligations for feature stories where applicable;
- grounded Misuse and Failure candidates whose SUT ownership is checked against
  `projectContext.md` and architecture boundaries.

## Source Evidence

- [Mastering the Requirements Process 3e vs. CaTDD](../../../refDocs/books/Mastering-the-Requirements-Process-3e_vs_CaTDD.md)
- [Interactive Oversight, HiddenLens, and SWE-Clar vs. CaTDD](../../../refDocs/papers/2602.04210v2_InteractivePRD_vs_CaTDD.md)
- [SeGa, Spec-Driven PBT, and Attack Trees vs. CaTDD](../../../refDocs/papers/2604.23509v3_SeGa_vs_CaTDD.md)
- [PRDBench and Zero2Repo vs. CaTDD](../../../refDocs/papers/2510.24358v3_PRDBench_vs_CaTDD.md)
- [PRD with LLMs synthesis](../../../refDocs/papers/PRD_with_LLM_vs_CaTDD.md)

## Scope Note

This issue refines PRD analysis quality. It does not authorize editing the
closed story directly, inventing acceptance criteria, changing unrelated
commands, or generating user stories during import.

## Analysis Decision

### Evidence Inventory

| Source | Facts Found | Confidence | Remaining Gap |
| --- | --- | --- | --- |
| Imported issue | Names three refinement groups, exact mechanisms, ownership boundaries, and source studies | high | None for P0 scope |
| Volere study | Supplies requirements-process gate, boundary, stakeholder, quality, and formality concepts | high | Detailed prose remains research reference |
| Interactive Oversight / HiddenLens study | Supplies five-module closed-form elicitation and hidden-assumption concepts | high | The issue already selects the required behavior |
| SeGa / Spec-Driven PBT study | Supplies functionality, invariant, and property-oriented separation | high | Implementation remains a command-contract concern |
| PRDBench / Zero2Repo study | Supplies tail-rule, interface-ownership, and relevance-scoping lessons | high | Exact scoring heuristics are not required for the command contract |
| Current command, method, template, and local test | Establish the brownfield surfaces and existing Product Requirements workflow | high | No unrelated surface is needed |

### Candidate Evaluation

| Candidate | Interpretation | Evidence Strength | Size / Risk | Decision |
| --- | --- | --- | --- | --- |
| A | One successor story for an integrated PRD-analysis quality pipeline | High: all three groups share the command and required outputs | Acceptable: bounded to the same source slice | Selected |
| B | Three independent stories, one per research group | High individually | Higher coordination cost and repeated edits to the same command/test | Rejected: no independent delivery value yet |
| C | Directly edit the closed prior story | Low: it is already closed and should remain historical evidence | High lifecycle risk | Rejected |
| D | Treat as only a HARNESS evolution proposal | Low: the requirement changes command/method contracts rather than only harness behavior | Wrong ownership lane | Rejected |

The story remains one slice because the five-module elicitation feeds the
Hidden Assumption Sweep, the Volere gateway feeds the completeness verdict, and
the functionality/invariant index, tail ledger, and interface split consume the
same PRD evidence spans. Splitting would create coordination overhead without
creating independent user value.

## Generated Artifacts

- `.catdd/spec/todoUS/20261128-refine-product-require-analysis-quality-UserStory.md`
- `README_UserStories.md`

## Chat History

| Turn # | Speaker / Prompt | Question or Proposal | Developer Answer / Decision | Impact on Story / Scope |
| --- | --- | --- | --- | --- |
| 1 | Developer | "Tell me which can be used to refine our SPEC_analyzeProductRequire slash command to produce high quality PRD?" | The Volere, InteractivePRD/HiddenLens, SeGa/PBT, and PRDBench/Zero2Repo references were selected as the strongest complementary sources. | Established the evidence base and three refinement groups. |
| 2 | Developer | "refine selected top3 into SPEC_analyzeProductRequire" | The developer requested all three selected groups be converted into the command's improved behavior. | Bounded the story to one integrated PRD-analysis quality pipeline. |
| 3 | CodeAgent | Should the three groups be separate stories or one cohesive successor story? | Evidence showed one shared command, template, method, and local test surface; no independent delivery slice was requested. | Candidate A selected; Candidates B-D recorded as alternatives. |
| 4 | CodeAgent | Which changes are authorized? | The previously confirmed scope remains `slashCommands/**` and `methodPrompts/**`; lifecycle artifacts are written only by owning `SPEC_*` commands. | Deferred installers, adapters, skills, runtime layers, and unrelated docs. |
| 5 | CodeAgent | Are any acceptance questions blocking story creation? | The issue names exact mandatory mechanisms, source ownership, conservation, and failure behavior. The compatibility wording remains a non-blocking supplemental decision. | Story marked Ready for `SPEC_openUserStory`. |

## Next Recommended Command

`/SPEC_openUserStory`

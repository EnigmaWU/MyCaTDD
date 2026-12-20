# Current CaTDD baseline for learnXyzAgent

**Last checked:** 2026-12-20 against MyCaTDD revision `eb9417b`.

Developers and [learnXyzAgent](README.md) start here to compare new research with CaTDD as it works today. This document summarizes the method; the linked sources define it. If they disagree, cite the canonical source and flag the discrepancy before drawing conclusions.

## What CaTDD does today

| Area | Current practice | Canonical sources |
| --- | --- | --- |
| Product intent | Comment-alive Test-Driven Development evolves `SPEC = youWantR + iWhyD + aiHowC`. `metaspec` controls the workflow; it is not the product specification. | [Glossary](../../README_UbiLang.md), [project boundaries](../../.catdd/spec/projectContext.md) |
| Requirements | Ground each acceptance criterion in a source-backed Example or Rule. When neither resolves, ask the developer and record the answer rather than inventing intent. | [Canonical method](../../methodPrompts/CaTDD_methodPrompt.md) |
| Verification | Express verification intent in structured comments before implementation. Trace source rules through `US / CaTDD-AC / TP / TC` to observable outcomes and RED/GREEN evidence. Cover P0 `Typical -> Edge -> Misuse -> Fault` by default, then apply P1/P2/P3 as appropriate. | [Method overview](../../methodPrompts/README.md), [test-point discovery](../../methodPrompts/CaTDD_methodPrompt-testPointDiscovery.md) |
| Consistency | SpecFlow checks specification sufficiency and tracks whether obligations retain their meaning across design, test skeletons and implemented tests. | [SpecFlow](../../slashCommands/flows/Px-SpecFlow.md), [task template and semantic-delta matrix](../../slashCommands/templates/SpecDoingUserStoryTasksTemplate.md) |

## What to look for in research

Start with the developer's learning agenda. Check [prior comparisons](../../refDocs/papers/) and the relevant canonical sources before calling an idea new. Look for ways to preserve developer intent, expose unsupported assumptions, strengthen test evidence or reduce review effort without losing traceability. State what the source demonstrates, what remains uncertain and how to verify an improvement against today's practice.

## When to update this baseline

Following a source, recommending a change, approving a proposal and importing an [issue](../../slashCommands/commands/Px-SpecFlow/SPEC_importIssue.md) or [feature](../../slashCommands/commands/Px-SpecFlow/SPEC_importFeature.md) do **not** change current practice. Keep those decisions in the research trajectory and SpecFlow records.

Once CaTDD has adopted and verified a change, the maintainer updates the affected row, links the changed canonical source and verification evidence, and refreshes the date and revision above. Link the originating research when applicable. Preserve earlier run trajectories so readers can tell which baseline each comparison used.

## Usage Example

From the repository root, check whether CaTDD already tracks semantic drift:

```sh
grep -n 'Cross-Artifact Semantic-Delta Matrix' README_UbiLang.md slashCommands/templates/SpecDoingUserStoryTasksTemplate.md
```

Expect the glossary definition and the task template's matrix heading. That matrix is current practice. The [DLA comparison](Papers/3805760.3814904_DLA_vs_CaTDD.md) proposes an additional check from planned behavior back to its authority. A `TRY` recommendation alone does not make that check part of CaTDD.

# workAgents::learnXyzAgent

**Status: V0 manual trial complete.** The [following lists](README_followingLists.md) and research reports exist today. The agent runtime, CLI and Web UI are not implemented yet.

## What and Why

`learnXyzAgent` is a CaTDD research agent that finds and follows **X: papers, Y: blogs, and Z: books**. It compares what those sources show with how CaTDD works today and recommends what to adopt, try, defer, or reject. The goal is to find concrete improvements without redoing research or importing ideas that haven't been reviewed.

## Version Roadmap

| Phase | Capability | Expected result |
| --- | --- | --- |
| V0 — Complete | Manual `llmAnalysis` | Compare a supplied paper with CaTDD and record the steps. See the [DLA comparison](Papers/3805760.3814904_DLA_vs_CaTDD.md) ([中文](Papers/3805760.3814904_DLA_vs_CaTDD_ZH.md)) and [trajectory](Papers/3805760.3814904_DLA_trajectory.md). |
| V1 — Planned | Runnable local `llmAnalysis` | Give the agent a local document and a learning agenda. Get a cited CaTDD comparison that follows the [report template](README_Xyz_vs_CaTDD_Template.md), and a run trajectory, without web search. |
| V2 — Planned | Online Discover and Follow | Find new sources, then recheck approved sources against saved checkpoints on demand. |
| V3 — Planned | Iterative `deepResearch` | Start from a question, investigate it across sources, and report where the evidence agrees, conflicts or falls short. |
| V4 — Planned | Knowledge across runs | Reuse prior findings and review decisions, and show which conclusions change when new evidence arrives. |

**Next manual experiment:** Before designing the `deepResearch` runtime, investigate how CaTDD can prevent semantic drift and unsupported assumptions throughout the SPEC lifecycle. Record the search steps, rejected sources, counterevidence and whether the findings change the DLA recommendation.

## CaTDD Baseline

[README_latestCaTDD.md](README_latestCaTDD.md) is the starting point for every run. It describes what CaTDD does today and what matters when judging an improvement. Maintainers refresh it after CaTDD adopts and verifies a change, not when a proposal merely enters SpecFlow.

The developer supplies a **learning agenda** for local analysis, Discover or `deepResearch`: the question to investigate and any constraints on acceptable changes. The baseline tells us what already exists; the agenda tells us what to explore next.

## Learning Loop

The agent learns about possible improvements; **CaTDD changes only through its reviewed development lifecycle**. Research recommendations are not current practice.

```mermaid
flowchart TD
    A[Load README_latestCaTDD.md and learning agenda] --> B[Discover, Follow, or DeepResearch]
    B --> C[Analyze evidence against current CaTDD]
    C --> D[Record report and trajectory]
    D --> E{Developer approves proposal?}
    E -->|No: defer or reject| F[Keep baseline unchanged]
    F --> B
    E -->|Yes| G[Import into SpecFlow]
    G --> H[Design, implement, test, and review]
    H --> I{Adopted and verified?}
    I -->|No| J[Record outcome; keep baseline unchanged]
    J --> B
    I -->|Yes| K[Update README_latestCaTDD.md with canonical evidence]
    K --> A
```

1. **Anchor:** Load [README_latestCaTDD.md](README_latestCaTDD.md), the relevant canonical CaTDD sources, and the developer's learning agenda. Record the baseline revision in the trajectory.
2. **Research:** Analyze a supplied local source, discover candidates, follow approved sources, or iterate through `deepResearch`. Record sources, rejected leads, uncertainty and unresolved questions.
3. **Synthesize:** Compare source evidence with current CaTDD. Cite both sides, distinguish findings from inference, and recommend adopt, try, defer or reject with a way to verify the claimed benefit.
4. **Review:** The developer decides whether to follow a source and separately whether to approve its proposal. A source-tracking decision alone is not proposal approval.
5. **Intake:** Only an explicitly approved proposal may be handed to [`SPEC_importIssue`](../../slashCommands/commands/Px-SpecFlow/SPEC_importIssue.md) for a problem in existing behavior or [`SPEC_importFeature`](../../slashCommands/commands/Px-SpecFlow/SPEC_importFeature.md) for a new capability. Intake records work for SpecFlow; it does not mean CaTDD has adopted the idea.
6. **Adopt and verify:** CaTDD changes only through its normal SpecFlow design, implementation, test and review process. Keep the prior baseline while the proposal is pending, deferred, rejected or not yet verified.
7. **Refresh:** After adoption and verification, update the affected baseline statements with links to canonical artifacts and verification evidence, and refresh its revision/date. Preserve earlier trajectories as records of the baseline used for those runs.

If evidence is insufficient, the proposal is rejected or deferred, or implementation does not pass its verification, record that outcome in the research/SpecFlow record and retain the existing baseline.

## Who, When, and Where

CaTDD developers and maintainers choose the research focus, approve sources to follow, and decide which proposals enter SpecFlow. Runs start **on demand** from the terminal or a browser. There are no scheduled or unattended runs.

| Planned interface | What the developer can do |
| --- | --- |
| **CLI** | Start Discover or Follow from the terminal, inspect source evidence and proposals, and approve or decline them. |
| **Web UI** | Start the same runs in a browser, browse sources and changes, and review the same proposals. |

Both interfaces use one research workflow and share the saved following lists, source checkpoints, and proposal decisions. A source approved in one interface can be refreshed from the other. [refDocs](../../refDocs/) contains prior research; the [EPIC comparison](../../refDocs/papers/2610.07534_vs_CaTDD.md) shows the depth expected of a detailed analysis, and the [report template](README_Xyz_vs_CaTDD_Template.md) fixes the structure every comparison follows.

## How

For a supplied document, skip `webSearch` and go straight from `keyCaTDD` to `llmAnalysis`. For `deepResearch`, plan the investigation, then repeat `webSearch` and `llmAnalysis` as findings raise new questions. Stop when the evidence answers the question or the research budget is exhausted. Bring the synthesis, unresolved questions and trajectory to `devReview`.

0. **keyCaTDD — Load the baseline and anchor the run.** Read the [current baseline](README_latestCaTDD.md), check the relevant canonical sources it links to, and record the revision in the run trajectory. Cite current behavior and state what improvement would look like.
1. **webSearch — Discover or Follow.** Discover checks prior analyses before searching for new sources. It prefers primary sources and records the link and version, edition, or publication date. Follow rechecks approved sources against their saved checkpoints and reports **changed**, **unchanged**, or **unverified**. It never advances a checkpoint on an access or verification failure.
2. **llmAnalysis — Compare against CaTDD.** Write the report and its Chinese mirror with the [Xyz vs. CaTDD template](README_Xyz_vs_CaTDD_Template.md) ([中文](README_Xyz_vs_CaTDD_Template_ZH.md)). Cite the source section or page and the relevant CaTDD artifact. Separate source evidence from inference, state any access limits, and explain what would change and how to verify that it helps. If there is no actionable finding, say so.
3. **devReview — Separate tracking from intake.** A developer can approve following a source without approving its proposal. Only explicit approval of a proposal allows handoff to [`SPEC_importIssue`](../../slashCommands/commands/Px-SpecFlow/SPEC_importIssue.md) for a problem in existing behavior or [`SPEC_importFeature`](../../slashCommands/commands/Px-SpecFlow/SPEC_importFeature.md) for a new capability. The handoff includes evidence, affected CaTDD artifacts, and suggested verification. A research run does not edit the CaTDD method or implement the proposal.

Model and web-search providers, runtime storage, and installation details are open implementation decisions.

## Usage Example

**Completed manual `llmAnalysis` (2026-12-19):** We compared the [DLA paper](https://doi.org/10.1145/3805760.3814904) with CaTDD and checked our own planning advice against this README. Read the [comparison and proposed pilot](Papers/3805760.3814904_DLA_vs_CaTDD.md) ([中文](Papers/3805760.3814904_DLA_vs_CaTDD_ZH.md)), structured by the [report template](README_Xyz_vs_CaTDD_Template.md), or follow the [run trajectory](Papers/3805760.3814904_DLA_trajectory.md) to reproduce the evidence checks with your own copy of the paper. The proposal awaits developer review.

**Planned end-to-end run:** Start Discover from the CLI with the learning agenda “How can CaTDD detect unsupported assumptions in a story's plan before implementation without weakening source-backed traceability or adding unnecessary review overhead?” The agent loads the CaTDD Baseline above, checks prior research, and finds candidate sources. Review the evidence in the Web UI and approve a promising source for tracking. On a later run, use Follow from either interface to check for updates. Nothing enters SpecFlow unless you approve a specific proposal.

**Available today:** From the repository root, read the sources approved during the manual trial:

```sh
cat workAgents/learnXyzAgent/README_followingLists.md
```

This displays the recorded checkpoints; it does not fetch updates or start the agent.

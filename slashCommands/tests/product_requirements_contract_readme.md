# Product Requirements Contract Test

## Purpose

Verify the local Markdown command, template, flow, guide, and method sources that
define living Product Requirements, selected-feature story handoff, and the
PRD-analysis quality refinements for:

- `US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`)
- `US-catddMaintainer-improveProductRequirementAnalysisQuality` (`US-261128.162112`)

The test is dependency-free, reads repository files, does not use the network,
does not execute product runtime behavior, and does not mutate the source tree.

## Status

- Baseline scope: 45 active TCs in P0 Functional.
- Current refinement scope: 19 active TCs in P0 Functional.
- Historical lineage: 10 explicitly superseded TCs retained as inactive.
- Current phase: post-product-code GREEN.
- Active markers: 64 `🟢 GREEN/PASSED`.
- Verified full-suite result:
  `SUMMARY: passed=64 failed=0`.

## Covered

| Category | Active TCs | Coverage |
| --- | --- | --- |
| Typical | `TC-001`, `TC-008`, `TC-010..011`, `TC-019..025`, `TC-036..050` | Intake, living PRD, feature handoff, wave/delta, source delivery |
| Edge | `TC-051..054` | Proportionality, option tree, solution quarantine, non-PRD coexistence |
| Misuse | `TC-016`, `TC-026`, `TC-028..031`, `TC-055..056` | Invalid source, IDs, paths, story shape, and orientation |
| Fault | `TC-018`, `TC-032..035`, `TC-057..058` | Workspace, roots, input, readability, and conservation failures |

### Current Refinement

| Category | TCs | Coverage |
| --- | --- | --- |
| Typical | `TC-059..069` | Volere boundaries, probe dispositions, Quality Gateway, elicitation/checkpoints, hidden assumptions, index/tail conservation, source synchronization, obligation ownership |
| Edge | `TC-070..073` | Formality breakout, preference reopening, relevance-scoped extraction, verification-level handoff |
| Misuse | `TC-074..075` | Premature interface quarantine, grounded Misuse/Failure and SUT ownership |
| Fault | `TC-076..077` | Incomplete-quality blocking, drift diagnostic |

Authoritative TP definitions and coverage live in
[README_DetailVerifyDesign](README_DetailVerifyDesign.md).

## Manual

Run from the repository root:

```bash
sh slashCommands/tests/product_requirements_contract.sh
```

Before refinement product-code implementation the expected result was:

```text
SUMMARY: passed=45 failed=19
```

The current required result is:

```text
SUMMARY: passed=64 failed=0
```

To run one TC during diagnosis:

```bash
CATDD_TEST_CASE=TC-059 sh slashCommands/tests/product_requirements_contract.sh
```

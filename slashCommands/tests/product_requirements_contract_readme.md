# Product Requirements Contract Test

## Purpose

Verify the local Markdown command, template, flow, guide, and method sources that
define living Product Requirements, selected-feature story handoff, and the
PRD-analysis quality refinements for:

- `US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`)
- `US-catddMaintainer-improveProductRequirementAnalysisQuality` (`US-261128.162112`)
- `US-catddMaintainer-normalizePrdFeatureExpectationLanguage` (`US-261129.212225`)

The test is dependency-free, reads repository files, does not use the network,
does not execute product runtime behavior, and does not mutate the source tree.

## Status

- Baseline scope: 45 active TCs in P0 Functional.
- Current refinement scope: 19 active TCs in P0 Functional.
- Current FEAT/EXP scope: 30 active TCs in P0 Functional.
- Historical lineage: 10 explicitly superseded TCs retained as inactive.
- FEAT/EXP historical design lineage: 11 aggregate TPs and 11 unmaterialized
  planned TCs retired behind atomic replacements.
- Current phase: pre-product-code RED.
- Active markers: 66 `🟢 GREEN/PASSED` and 28 expected `🔴 RED`.
- Current full-suite result:
  `SUMMARY: passed=66 failed=28`.

## Covered

| Category | Active TCs | Coverage |
| --- | --- | --- |
| Typical | `TC-001`, `TC-008`, `TC-010..011`, `TC-019..025`, `TC-036..050` | Intake, living PRD, feature handoff, wave/delta, source delivery |
| Edge | `TC-051..054` | Proportionality, option tree, solution quarantine, non-PRD coexistence |
| Misuse | `TC-016`, `TC-026`, `TC-028..031`, `TC-055..056` | Invalid source, IDs, paths, story shape, and orientation |
| Fault | `TC-018`, `TC-032..035`, `TC-057..058` | Workspace, roots, input, readability, and conservation failures |
| FEAT/EXP Typical | `TC-089..099`, `TC-102..105` | FEAT/EXP hierarchy, 5W1H, registers, conservation, handoff, and synchronized surfaces |
| FEAT/EXP Edge | `TC-106..110` | Typed obligations, unresolved state, internal-HOW quarantine, and legacy mapping |
| FEAT/EXP Misuse | `TC-101`, `TC-111..114` | Unknown FEAT, CAP/CL drift, competing product keys, unresolved promotion, and per-EXP stories |
| FEAT/EXP Fault | `TC-100`, `TC-115..118` | PRD immutability, missing surfaces, conservation loss, alias corruption, and blocked completion |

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

Before FEAT/EXP product implementation, the expected result is:

```text
SUMMARY: passed=66 failed=28
```

After FEAT/EXP product implementation, the required result is:

```text
SUMMARY: passed=94 failed=0
```

To run one TC during diagnosis:

```bash
CATDD_TEST_CASE=TC-089 sh slashCommands/tests/product_requirements_contract.sh
```

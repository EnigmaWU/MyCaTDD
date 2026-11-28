# Product Requirements Contract Test

## Purpose

Verify the local Markdown command, template, flow, guide, and method sources that
define living Product Requirements and the selected-feature story handoff for
`US-specDeveloper-supportProductRequirementsInSpecFlow` (`US-261118.221254`).

The test is dependency-free, reads repository files, does not use the network,
does not execute product runtime behavior, and does not mutate the source tree.

## Status

- Review scope: 45 active TCs in P0 Functional.
- Historical lineage: 10 explicitly superseded TCs retained as inactive.
- Current phase: post-product-code GREEN.
- Active markers: 45 `🟢 GREEN/PASSED`.
- Verified result: all active TCs pass against the implemented Product
  Requirements source contract.

## Covered

| Category | Active TCs | Coverage |
| --- | --- | --- |
| Typical | `TC-001`, `TC-008`, `TC-010..011`, `TC-019..025`, `TC-036..050` | Intake, living PRD, feature handoff, wave/delta, source delivery |
| Edge | `TC-051..054` | Proportionality, option tree, solution quarantine, non-PRD coexistence |
| Misuse | `TC-016`, `TC-026`, `TC-028..031`, `TC-055..056` | Invalid source, IDs, paths, story shape, and orientation |
| Fault | `TC-018`, `TC-032..035`, `TC-057..058` | Workspace, roots, input, readability, and conservation failures |

Authoritative TP definitions and coverage live in
[README_DetailVerifyDesign](README_DetailVerifyDesign.md).

## Manual

Run from the repository root:

```bash
sh slashCommands/tests/product_requirements_contract.sh
```

Before product-code implementation the expected result is:

```text
SUMMARY: passed=0 failed=45
```

After product-code implementation the required result is:

```text
SUMMARY: passed=45 failed=0
```

To run one TC during diagnosis:

```bash
CATDD_TEST_CASE=TC-019 sh slashCommands/tests/product_requirements_contract.sh
```

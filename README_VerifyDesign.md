# MyCaTDD Verification Design

This is the routing index for current SpecCoding verification artifacts.

## Active Story and Design Inputs

- Story: `US-catddMaintainer-syncBilingualActionBookAndPdfs`
- StoryIdAlias: `US-261129.110338`
- Active story:
  [.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md](.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory.md)
- Task plan:
  [.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory-Tasks.md](.catdd/spec/doneUS/20261129-sync-action-book-five-chapter-current-catdd-UserStory-Tasks.md)
- Detail design: [devBooks/README_DetailDesign.md](devBooks/README_DetailDesign.md)
- Authoritative TP ledger and discovery report:
  [devBooks/README_DetailVerifyDesign.md](devBooks/README_DetailVerifyDesign.md)
- Architecture design: N/A; this story changes documentation sources, derived
  PDFs, and local verification tooling without changing a runtime topology or
  system composition.
- Architecture verification:
  [devBooks/README_ArchVerifyDesign.md](devBooks/README_ArchVerifyDesign.md);
  it owns `UserTesting` promotion only and claims no runtime-topology change.

## Verification Routing

| Concern | Canonical owner |
| --- | --- |
| Behavior inventory and P0/P1/P2/P3 discovery sweeps | [devBooks/README_DetailVerifyDesign.md](devBooks/README_DetailVerifyDesign.md) |
| Authoritative `US-261129.110338-TP-*` definitions and AC/TC links | [devBooks/README_DetailVerifyDesign.md](devBooks/README_DetailVerifyDesign.md) |
| CaTDD category routing for source and PDF checks | [devBooks/README_DetailVerifyDesign.md](devBooks/README_DetailVerifyDesign.md) |
| Renderer, transaction, and rollback design | [devBooks/README_DetailDesign.md](devBooks/README_DetailDesign.md) |
| `UserTesting` environment and promotion strategy | [devBooks/README_ArchVerifyDesign.md](devBooks/README_ArchVerifyDesign.md) |
| Planned UnitTesting category files | `devBooks/tests/test_action_book_sync_funcValidTypical.py`, `test_action_book_sync_funcValidEdge.py`, `test_action_book_sync_funcInvalidMisuse.py`, and `test_action_book_sync_funcInvalidFault.py` |
| Manual source, bilingual, and PDF acceptance | Active story TASKs under `UA-01..UA-04` and `TP-017..TP-020` |
| Live RED/GREEN and review status | Story TASKs |

## Level and Boundary Summary

| Level | Assembly | What it proves | What it does not prove |
| --- | --- | --- | --- |
| `UnitTesting` | Local Markdown bundles and deterministic publication-tool seams | Exact chapter structure, technical-token preservation, source-to-PDF provenance, PDF structure, stale-PDF rejection, and rollback behavior | Editorial accuracy, idiomatic translation quality, or final visual readability |
| `UserTesting` | Final bilingual publication artifacts | Current-source claims, reference-era placement, idiomatic Chinese fidelity, and page-by-page PDF usability | Internal implementation behavior beyond the observed output |
| `SysTesting` | N/A | No service, module-composition, or runtime integration boundary is introduced | Not applicable |

No mock-system-runtime evidence is claimed as CLOSED. CaTDD closure evidence comes
from real local source files, real staged PDFs, and recorded manual inspection.

## Required P0 Coverage

| Category | Required | Primary evidence |
| --- | --- | --- |
| Typical | Yes | Five-chapter sets, current command references, source digests, PDF structure, classical/modern boundaries, editorial source review, PDF walkthrough |
| Edge | Yes | Natural Chinese adaptation, technical-token preservation, and idiomatic fidelity without structural drift |
| Misuse | Yes | Rejection of async/CLI material, stale PDFs, and PDF-as-source input |
| Fault | Yes | Renderer/font failure preservation, two-file rollback, and named source-gate diagnostics |

## Traceability Gate

The authoritative traceability contract is:

```text
US-catddMaintainer-syncBilingualActionBookAndPdfs
  -> 10 CaTDD-ACs in the active story and README_UserStories.md
  -> 20 TPs in README_DetailVerifyDesign.md
  -> 20 planned TCs in devBooks/tests/ or the manual UserTesting walkthrough
```

Every implemented TC must carry `@[US]`, `@[StoryIdAlias]`, `@[AC]`, `@[TP]`,
`@[TC]`, and the matching `@[Trace]` rows. Test implementations may not redefine
TP ownership or expected meaning away from the detail verification design.

## Validation Commands

After implementation, the designated commands are:

```text
python3 scripts/renderActionBooks.py --check
python3 scripts/renderActionBooks.py --render
python3 scripts/renderActionBooks.py --verify
python3 -m unittest discover -s devBooks/tests -p "test_action_book_sync_*.py"
```

These commands are planned at detail-design time and become executable during
`SPEC_designTests` and `SPEC_implTests`.

## Status

- Requirement review: `PASS`
- Detail design: `PASS` on second review with advisory severity
- Discovery ledger: 0 `DESIGNED`, 0 `QUESTION`, 0 `EXCLUDED`, 0 `REFERRED`, 20 `GAP` pending TC materialization
- `UserTesting` promotion: `TP-017..TP-020` owned by the module architecture-verification design
- Architecture verification: `PASS (verification-only)` with advisory severity
- Test skeletons: `PASS`; 20/20 TCs declared
- Implemented tests: pre-code `PASS`; 18 semantic RED / 2 GREEN
- Product implementation: complete; product review `PASS`
- Final verification: 20/20 tests GREEN; PDF digests and full-page visual review pass
- Post-code test review: `PASS`
- Pre-close commit: `e07c802`
- Lifecycle: `DONE`; story/tasks moved to `doneUS`
- Post-close commit: complete
- Merge: auto-skipped; no dedicated story branch
- Immediate next action: none

---

## Historical Verification: Completed `utCodeAgentCLI` Story

The material below is retained as historical verification design for the
completed `utCodeAgentCLI` story and is not the current routing authority.

- Historical story: [.catdd/spec/doneUS/20260628-utCodeAgentCLI-US-USER-01-UserStory.md](.catdd/spec/doneUS/20260628-utCodeAgentCLI-US-USER-01-UserStory.md)
- Historical TASKs: [.catdd/spec/doneUS/20260628-utCodeAgentCLI-US-USER-01-TASKs.md](.catdd/spec/doneUS/20260628-utCodeAgentCLI-US-USER-01-TASKs.md)
- Module design authority: [codeAgents/utCodeAgentCLI/README_ArchDesign.md](codeAgents/utCodeAgentCLI/README_ArchDesign.md)
- Target test files (32-AC redesign):
  - [codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidTypical.ts](codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidTypical.ts) — 10 Typical ACs (AC-01~AC-10)
  - [codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidEdge.ts](codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidEdge.ts) — 10 Edge ACs (AC-11~AC-20)
  - [codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts](codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts) — 9 Misuse ACs (AC-21~AC-28, AC-32)
  - [codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidFault.ts](codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidFault.ts) — 3 Fault ACs (AC-29~AC-31)

## Testing Definition

- UnitTesting verifies behavior at parser/validator function scope.
- SysTesting verifies behavior at CLI invocation validation scope.
- UserTesting verifies end-to-end CLI interaction flow.

Rules:

- For this slice, UnitTesting and SysTesting are aligned at the CLI validation boundary, because this project declares no subdivision below it.
- UnitTesting and SysTesting both use CaTDD categories.
- UserTesting remains full-flow verification outside category skeleton design.

## Test Strategy

Design P0 Functional coverage first for argument validation because this story is a contract-gate before any runtime behavior dispatch. Tests prioritize fail-fast diagnostics and deterministic success pass-through.

## CaTDD Category Coverage

| Priority | Category | Scope | Required Now | Notes |
| --- | --- | --- | --- | --- |
| P0 | Functional: Typical | Valid invocation success path (AC-01~AC-10) | Yes | Covers `TC-ARG-001..TC-ARG-010` in `test_us_user_01_funcValidTypical.ts`. |
| P0 | Functional: Edge | Valid boundary or mode variation (AC-11~AC-20) | Yes | Redesigned from non-required to required with 10 Edge ACs in `test_us_user_01_funcValidEdge.ts`. |
| P0 | Functional: Misuse | Invalid caller argument checks (AC-21~AC-28, AC-32) | Yes | `TC-ARG-021..TC-ARG-026` GREEN, `TC-ARG-027..TC-ARG-031` PLANNED in `test_us_user_01_funcInvalidMisuse.ts`. |
| P0 | Functional: Fault | File-path failure handling (AC-29~AC-31) | Yes | `TC-ARG-029..TC-ARG-033` GREEN, `TC-ARG-034..TC-ARG-035` PLANNED in `test_us_user_01_funcInvalidFault.ts`. |
| P1 | Design: State/Capability/Concurrency | Parser/validator internals | No | Defer until runtime state model requires dedicated tests. |
| P2 | Quality: Performance/Robust/Compatibility/Configuration | CLI quality envelopes | No | Defer until executable implementation baseline exists. |

## US/AC/TC Traceability

| US | AC | TC | Test File | Status |
| --- | --- | --- | --- | --- |
| US-USER-01 | AC-01~AC-10 | TC-ARG-001..TC-ARG-010 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidTypical.ts | PLANNED/GREEN |
| US-USER-01 | AC-11~AC-20 | TC-ARG-011..TC-ARG-020 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidEdge.ts | PLANNED |
| US-USER-01 | AC-21 | TC-ARG-021..TC-ARG-023 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | GREEN |
| US-USER-01 | AC-25 | TC-ARG-024 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | GREEN |
| US-USER-01 | AC-23, AC-24 | TC-ARG-025..TC-ARG-026 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | GREEN |
| US-USER-01 | AC-22 | TC-ARG-027 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | PLANNED |
| US-USER-01 | AC-26 | TC-ARG-028 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | PLANNED |
| US-USER-01 | AC-27 | TC-ARG-029 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | PLANNED |
| US-USER-01 | AC-28 | TC-ARG-030 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | PLANNED |
| US-USER-01 | AC-32 | TC-ARG-031 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidMisuse.ts | PLANNED |
| US-USER-01 | AC-29 | TC-ARG-029..TC-ARG-033 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidFault.ts | GREEN |
| US-USER-01 | AC-30 | TC-ARG-034 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidFault.ts | PLANNED |
| US-USER-01 | AC-31 | TC-ARG-035 | codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcInvalidFault.ts | PLANNED |

## Test Case Design Notes

```text
TC-ARG-004:
  @[Name]: verifyBehaviorList_byUnknownBehave_expectAllValidAlternatives
  @[Category]: Misuse
  @[Purpose]: Ensure unknown behavior values produce deterministic guidance.
  @[Brief]: Invoke parser/validator with invalid --behave and inspect stderr plus exit code.
  @[Expect]: Exit code 1 and list of valid behavior alternatives.
```

## Risks and Deferred Coverage

- Diagnostic wording brittleness -> keep assertions on key phrases and argument names, not entire prose.
- P1 internal-state coverage deferred -> enable once parser/executor state transitions are executable.
- P2 quality coverage deferred -> enable once baseline implementation exists and can be profiled.

## Embedded and Digital Media Verification Points

Embedded software points:

- Hardware interaction tests: not applicable for this CLI story.
- Timing tests: not applicable for this CLI story.
- Resource tests: basic path and config resource checks are covered in P0 Fault.
- Fault injection: missing file paths are modeled as deterministic fault inputs.

digital video/audio points:

- Pipeline tests: not applicable.
- Media quality tests: not applicable.
- Sync tests: not applicable.
- Format tests: not applicable.

## Usage Example

Run from repository root to inspect the designed skeleton file:

```bash
sed -n '1,220p' codeAgents/utCodeAgentCLI/SysTests/test_us_user_01_funcValidTypical.ts
```

Expected result: category-specific CaTDD UnitTesting files with `@[US]`, `@[AC]`, `@[TC]`, `@[Category]`, and `@[Status]: GREEN` tags where executable TCs exist.

## Review Checklist

- P0 Functional classification follows the methodPrompts formula: ValidFunc(Typical + Edge) + InvalidFunc(Misuse + Fault).
- Every TC traces to AC and US-USER-01.
- Deferred coverage reasons are explicit.

# Product Requirements

> Living `youWantR` root. Replace placeholders while preserving source IDs,
> clause provenance, and explicit non-binding solution hints.

## PAM Goals

| Goal ID | Persona / Actor | Goal | Success Measure |
| --- | --- | --- | --- |
| `PRD-PAM-001` | `<actor>` | `<goal>` | `<observable metric>` |

## Work and Product Boundary

Record the business events, absent or refused Non-Events, Brown Cow essence,
Business Use Cases (BUC), and Product Use Cases (PUC).

| Boundary ID | Event / Non-Event | BUC | Brown Cow Essence | PUC |
| --- | --- | --- | --- | --- |
| `PRD-BND-001` | `<event>` | `<BUC>` | `<what must remain true>` | `<PUC>` |

## Domain Glossary and Data Dictionary

| Term / Data ID | Meaning | Type / Unit | Owner |
| --- | --- | --- | --- |
| `PRD-DATA-001` | `<term>` | `<type>` | `<owner>` |

## Event-CRUD and Non-Event Checks

| Domain Data | Create | Read | Update | Delete | Required Non-Event |
| --- | --- | --- | --- | --- | --- |
| `<entity>` | `<check>` | `<check>` | `<check>` | `<check>` | `<refusal or absence>` |

## Atomic PRD Clause and Fit-Criterion Ledger

Every source clause and fit criterion MUST have exactly one disposition:
`MATERIALIZED`, `WAITING_ROOM`, `ARCH_DRIVER`, or approved `EXCLUDED`.

| Source ID | Clause / Fit Criterion | Originator | Sat / Dissat | Conflicts | Disposition | Target |
| --- | --- | --- | --- | --- | --- | --- |
| `PRD-CL-001` | `<verbatim obligation>` | `<source>` | `<fit criterion>` | `<none or ref>` | `<disposition>` | `PRD-CAP-001` |

## Cross-Story Workflow Invariants

| Invariant ID | Rule | Applies To |
| --- | --- | --- |
| `PRD-INV-001` | `<rule that MUST remain true across stories>` | `<features>` |

## Hidden NFR Sweep

Record assumptions that are not explicit in the source but are required for a
complete `youWantR` model.

| NFR ID | Axis | Assumption / Open Issue | Source |
| --- | --- | --- | --- |
| `PRD-NFR-001` | `<performance, reliability, security, usability, compatibility, operability>` | `<assumption>` | `<source or missing>` |

## Requirement Dependency DAG and Waiting Room

Wave 1 is the current focus. Waves 2..K remain in the Volere #26 Waiting Room
until `prd_operation: next_wave` updates the living PRD.

| Feature ID | Stable Capability | Wave | Depends On | Waiting Room State |
| --- | --- | --- | --- | --- |
| `PRD-CAP-001` | `<feature>` | `Wave-1` | `<none>` | `ACTIVE` |

## Open Issues

| Issue ID | Blocking | Question / Fit Conflict | Owner | Resolution |
| --- | --- | --- | --- | --- |
| `PRD-ISSUE-001` | `<yes or no>` | `<question>` | `<owner>` | `<pending>` |

## Candidate Solution Ideas and Brownfield Touchpoints

Premature `HOW` hints are non-binding. They MUST NOT become user-story
acceptance criteria without later architecture or detail-design approval.

| Idea ID | Reuse / Extend / New | Candidate Solution or Tech Hint | Binding |
| --- | --- | --- | --- |
| `PRD-IDEA-001` | `<REUSE or EXTEND or NEW>` | `<implementation hint>` | `no` |

## Usage Example

1. Import a source with `SPEC_importProductRequire`.
2. Analyze it into this PRD root with `SPEC_analyzeProductRequire` using
   `decompose`, `next_wave`, or `reconcile_delta`.
3. Select one current `PRD-CAP-*` feature.
4. Materialize exactly one traceable user story with `SPEC_analyzeFeature`.
